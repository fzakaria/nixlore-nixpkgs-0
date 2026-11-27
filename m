From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dovecot: external doveadm plugins do not load
Date: Fri, 27 Nov 2026 16:12:34 +0000
Message-ID: <594246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594246
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

I am using the [dovecot wormhole plugin](https://codeberg.org/errror/wormhole/) which ports the 2.3 replication to 2.4 as a plugin.[^sigh]
However using the plugin does not work on NixOS, since the plugin uses a *doveadm* plugin (as opposed to *pigeonhole* which only has *mail_plugins*).
[*doveadm* plugins are not picked up by the dovecot packaged in NixOS](https://codeberg.org/errror/wormhole/issues/13#issuecomment-28663663).

[^sigh]: Dear dovecot: if your solution to "I want fully redundant mail infrastructure" is "use NFS"; thanks for your solution, I'd like to keep my problem instead.

### Steps to reproduce

Here's a full reproducer which shows the test matrix of Patching Dovecot × Using the *repl* Plugin.

Only the unpatched "repl" variant will fail with the used *nixpkgs* (2786a2a72088ecf32aea5b3ec52099e6a7cff78f):

### Minimal reproducer

full reproducer
Put in a single directory, run `nix flake check`.
You can rewrite *flake.nix* to not be a flake without too much trouble.
These are container tests, so they might require extra flags or Nix settings to run.
```nix
# test.nix
{ withPatch ? false
, mode ? "repl"
}:

let

  dovecot-config = { pkgs, lib, config, ... }:
  {
    # create the mail directory
    systemd.tmpfiles.settings."50-mail"."/var/mail".v = { user = config.services.dovecot2.settings.mail_uid; group = config.services.dovecot2.settings.mail_gid; mode = "0750"; };

    environment.systemPackages = with pkgs;
    [
      # required dovecot plugin, needs to be here to be linked in /run/current-system (which the modules are loaded from)
      dovecot_wormhole
      # a bunch of commands just for testing
      (pkgs.writeScriptBin "create-email-lda"
      ''
        #!${pkgs.runtimeShell}
        exec ${pkgs.dovecot}/libexec/dovecot/deliver -d user@example.com <<"END"
        From: root@localhost
        To: user@example.com
        Subject: LDA test

        This is an email via LDA.
        END
      '')
      (pkgs.writeScriptBin "create-email-lmtp"
      ''
        #!${pkgs.runtimeShell}
        exec ${lib.getExe pkgs.netcat} -NU /run/dovecot2/lmtp <<END >&2
        MAIL FROM:<root@localhost>
        RCPT TO:<user@example.com>
        DATA
        From: root@localhost
        To: user@example.com
        Subject: LMTP test

        This is an email via LMTP.$(printf "\\r")
        .$(printf "\\r")
        END
      '')
      (pkgs.writeScriptBin "delete-single-email"
      ''
        #!${pkgs.python3.interpreter}
        import sys
        import imaplib

        with imaplib.IMAP4('localhost') as imap:
          imap.login('user@example.com', 'test123')
          imap.select()
          status, refs = imap.search(None, 'ALL')
          assert status == 'OK'
          assert len(refs) == 1
          refs = list(refs[0].split())
          assert len(refs) == 1
          for ref in refs:
            print(f"marking {ref} as deleted", file=sys.stderr)
            imap.store(ref, '+FLAGS', '\\Deleted')
          status, expunge = imap.expunge()
          assert status == 'OK'
          print(f"expunging: {expunge}", file=sys.stderr)
      '')
    ];

    # these are tests and we want the doveadm port to be reachable (and I'm lazy)
    networking.firewall.enable = false;

    # for DRY reasons put this in a known place
    environment.etc.dovecot_passwd.source = pkgs.writeTextFile
    {
      name = "dovecot-passwd";
      text =
      ''
        # passwd test123 (via openssl passwd -6)
        user@example.com:$6$1Gf4JQPIFw9Ul7I.$Aa8BRzjsdR5SD5NPa/5LpqK..NDlwrW38CD2b6sLwZlktJQTLv4xP3xwDzYT80CFAmDiMiSercA7s2JV19LY3.::::::
      '';
    };

    services.dovecot2 =
    {
      enable = true;
      enablePAM = false;

      # Workaround for upstream only changing the module dir with a patch, but leaving the doveadm module dir untouched.
      # When used with wormhole, this causes doveadm to not load the required plugin and thus lack the repl commands.
      package = lib.mkIf withPatch (pkgs.dovecot.overrideAttrs ({ configureFlags, postInstall, ... }:
      {
        configureFlags = builtins.filter (f: !lib.hasPrefix "--with-moduledir=" f) configureFlags ++
        [
          "--with-moduledir=/run/current-system/sw/lib/dovecot/modules"
        ];
        postInstall =
        ''
          ${postInstall}
          mv $out/run/current-system/sw/lib/dovecot/modules $out/lib/dovecot/modules
          rmdir --ignore-fail-on-non-empty --parents $out/run/current-system/sw/lib/dovecot
        '';
      }));

      # the actual config
      settings =
      {
        dovecot_config_version = pkgs.dovecot.version;
        # just to make sure it is equivalent to my setup, pkgs.dovecot.version should work too (unless you want downgrades)
        dovecot_storage_version = "2.3.21";

        # extra logs
        log_debug = "category=replication or category=doveadm";

        mail_driver = "maildir";
        mail_path = "/var/mail/%{ user | domain }/%{ user | username }";
        mail_uid = "vmail";
        mail_gid = "vmail";

        # make imap1 repl to imap2 and vice versa
        mail_replica = "tcp:${{ imap1 = "imap2"; imap2 = "imap1"; }.${config.networking.hostName}}:12345";
        # does not require the repl plugin to be loaded in doveadm when set to "sync", thus: use "sync" if dovecot doesn't load plugins properly, set to "repl" if your dovecot is fixed
        replication_dsync_command = mode;
        doveadm_port = 12345;
        doveadm_password = "test123";
        "service doveadm" =
        {
          "inet_listener doveadm" =
          {
            listen = "::";
            port = 12345;
          };
        };
        
        mail_plugins =
        {
          replication = true;
          notify = true;
        };

        ssl = "no";
        protocols = [ "imap" "lmtp" ];
        "service lmtp" =
        {
          "unix_listener lmtp" =
          {
            user = "vmail";
            group = "vmail";
          };
        };
        "passdb passdb" =
        {
          driver = "passwd-file";
          passwd_file_path = "/etc/dovecot_passwd";
          fields.scheme = "BLF-CRYPT";
        };
        "userdb userdb" =
        {
          driver = "passwd-file";
          passwd_file_path = "/etc/dovecot_passwd";
          fields =
          {
            uid = "vmail";
            gid = "vmail";
            home = "/var/mail/%{ user | domain }/%{ user | username }";
          };
        };
      };
    };
  };

in

  {
    name = "dovecot-nixos-test";

    containers =
    {
      # note that the configuration is essentially identical
      imap1.imports = [ dovecot-config ];
      imap2.imports = [ dovecot-config ];
    };

    testScript =
    ''
      from datetime import timedelta

      start_all()
      imap1.wait_for_unit("default.target")
      imap2.wait_for_unit("default.target")

      # debug information
      imap1.succeed("doveconf -n -P >&2")
      imap1.succeed("doveadm -Dv --help >&2")
      imap2.succeed("doveconf -n -P >&2")
      imap2.succeed("doveadm -Dv --help >&2")

      imap1.succeed("create-email-lda")
      imap2.wait_until_succeeds("cat /var/mail/example.com/user/new/*imap1* >&2 2>/dev/null", timedelta(seconds=60));
      imap1.succeed("delete-single-email");
      imap2.wait_until_fails("cat /var/mail/example.com/user/new/*imap1* >/dev/null", timedelta(seconds=60));
      imap2.succeed("create-email-lmtp")
      imap1.wait_until_succeeds("cat /var/mail/example.com/user/new/*imap2* >&2 2>/dev/null", timedelta(seconds=60));
      imap2.succeed("delete-single-email");
      imap1.wait_until_fails("find /var/mail/example.com/user/new/ -name '*imap*' | grep ^.", timedelta(seconds=60));
      imap1.fail("delete-single-email");
    '';
  }
```
```nix
# flake.nix
{
  inputs.nixpkgs.url = "https://git.shell.bsocat.net/nixpkgs/snapshot/nixpkgs-2786a2a72088ecf32aea5b3ec52099e6a7cff78f.tar.gz";

  outputs = { nixpkgs, ... }:
  {
    checks.x86_64-linux = nixpkgs.lib.pipe nixpkgs
    [
      (path: import path
      {
        system = "x86_64-linux";
        overlays = nixpkgs.lib.singleton (final: prev:
        {
          dovecot_wormhole = final.callPackage ./dovecot-wormhole.nix {};
        });
      })
      (pkgs: params: pkgs.testers.runNixOSTest (import ./test.nix params))
      (foo:
      {
        unpatched-repl = foo { withPatch = false; mode = "repl"; };
        patched-repl = foo { withPatch = true; mode = "repl"; };
        unpatched-sync = foo { withPatch = false; mode = "sync"; };
        patched-sync = foo { withPatch = true; mode = "sync"; };
      })
    ];
  };
}
```
```nix
# dovecot-wormhole.nix
{ lib

, stdenv
, fetchFromCodeberg

, autoreconfHook
, pkg-config

, dovecot
}:

stdenv.mkDerivation (finalAttrs:
{
  pname = "wormhole";
  version = "0.14";
  src = fetchFromCodeberg
  {
    owner = "errror";
    repo = "wormhole";
    tag = "v${finalAttrs.version}";
    hash = "sha256-N8tLUERUmhC6pMShINzVBCC839uc7CAWon59aq1aHrU=";
  };

  nativeBuildInputs =
  [
    autoreconfHook
    pkg-config
  ];

  buildInputs =
  [
    dovecot
  ];

  configureFlags =
  [
    "--with-dovecot=${dovecot}/lib/dovecot"
    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
    "--without-dovecot-install-dirs"
    "--enable-dsync-replacement"
  ];

  preConfigure =
  ''
    substituteInPlace src/replication/aggregator/aggregator-settings.c --replace-fail \
      ".executable = \"aggregator\"" \
      ".executable = \"$out/libexec/dovecot/aggregator\""
    substituteInPlace src/replication/replicator/replicator-settings.c --replace-fail \
      ".executable = \"replicator\"" \
      ".executable = \"$out/libexec/dovecot/replicator\""
  '';

  meta = {
    homepage = "https://people.mpi-klsb.mpg.de/~pcernko/wormhole.shtml";
    description = "Replication plugin for the Dovecot IMAP server";
    license = lib.licenses.lgpl21Only;
    platforms = lib.platforms.unix;
  };
})
```
### Expected behaviour

The `doveadm -Dv --help` step shows `/run/current-system/sw/lib/dovecot/modules/doveadm/lib20_doveadm_repl_plugin.so` being loaded.

### Screenshots

_No response_

### Relevant log output
```console
imap1 # [3100513.775634] imap1 dovecot[240]: doveadm: Error: doveadm: doveadm: Client sent unknown command: repl
```
### Additional context

See the *test.nix* file for a potential fix.

Also, if the maintainers of dovecot would want to, I'd appreciate if *wormhole* was being picked up and packaged <3

As a side-note, I'm typing this while GitHub is once again inaccessible to me, I will most likely not be able to comment further on this issue after posting it, hope the reproducer and suggested fix is enough to move this forward without input from my end.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.97.0-dev-5aaf3b9
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4wga7kqs4hp9dy29sr1zz9k3fdm5cffg-lix-2.97.0-dev-5aaf3b9/share`
 - nixpkgs: `/nix/store/94cryyr355finjqapfjkvqi9b919xydg-source`

### Notify maintainers

@dasJ @fpletz @helsinki-Jo @Jappie3 @Prince213

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594246
