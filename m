From: "plasmagoat" <plasmagoat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 27 Aug 2026 18:12:32 +0000
Message-ID: <552103.c5443308830@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-5443308830
X-GitHub-Login: plasmagoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been following the 0.16 module efforts for a while, great work on this one. I run a hand-rolled module with the same shape in my homelab (NDJSON plan applied through `stalwart-cli apply`, on 0.16 with RocksDB and an LDAP directory).

Two things I've been thinking about while running mine:

**Secrets in the plan end up in the nix store.** The plan is rendered at build time into `stalwart-provision.ndjson`, so any secret placed in `singletons` or `objects` (directory bind password, DNS provider tokens, S3 accessKey) becomes world-readable in the store. `passwordFile` only covers the credential used to run the apply. What worked for me: placeholders in the plan plus an option mapping placeholder names to files, spliced into a runtime copy of the ndjson right before the apply. Since placeholders are plain strings, they pass through plan rendering (and would pass through your schema check) untouched. The user side looks like:
```nix
services.stalwart.provision = {
  secretFiles.ldap-password = config.sops.secrets.stalwart-ldap-bind.path;
  objects.Directory = {
    match = [ "name" ];
    objects.dir-ldap = {
      "@type" = "Ldap";
      name = "ldap";
      bindPassword = "@@ldap-password@@";
      # ...
    };
  };
};
```
and the provision service loads each file with `LoadCredential`, then splices with `replace-secret` before calling apply:
```nix
script = ''
  install -m 600 ${sorted} "$RUNTIME_DIRECTORY/plan.ndjson"
  ${lib.concatLines (lib.mapAttrsToList (name: _: ''
    replace-secret '@@${name}@@' "$CREDENTIALS_DIRECTORY/${name}" "$RUNTIME_DIRECTORY/plan.ndjson"
  '') cfg.secretFiles)}
  stalwart-cli --url ${lib.escapeShellArg cfg.url} apply --file "$RUNTIME_DIRECTORY/plan.ndjson"
'';
```
(Replacement is textual, so a secret containing `"` or `\` would still break the JSON; worth a note in the option docs.)

**The bootstrap credential could be a module option.** Your example wires `STALWART_RECOVERY_ADMIN=admin:<secret>` into the env file and points `provision.passwordFile` at the same secret, which makes first boot fully declarative since a fresh registry seeds the default 8080 listener. But the two settings have to agree, and the pattern only exists in this thread. Something like `provision.bootstrapAdmin = { username, passwordFile }` that sets the env var on the stalwart service and reuses the credential for the apply would make it a supported path instead of a convention, and would remove the footgun of the env file and passwordFile drifting apart.

Minor: `--password $(cat ...)` on the ExecStart line makes the password briefly visible in the process list once it expands into stalwart-cli's argv.

Love the build-time typecheck against the shipped schema it's a great idea!
