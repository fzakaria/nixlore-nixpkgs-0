From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris-free
Date: Sat, 25 Apr 2026 14:55:04 +0000
Message-ID: <513245.c4319889917@nixpkgs.nixlore.dev>
In-Reply-To: <513245@nixpkgs.nixlore.dev>
References: <513245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513245#issuecomment-4319889917
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick follow-up: I noticed the original issue specifically mentioned `lutris-free`. 

Since `lutris-free` is a wrapper that only takes `lutris` as an input argument, applying `.override` directly to it with `buildFHSEnv` will result in an `unexpected argument` error. 

If you are using `lutris-free`, you need to override the underlying `lutris` package passed to it instead. Here is the corrected snippet for `lutris-free`:

```nix
(pkgs.lutris-free.override {
  # Override the underlying lutris package
  lutris = pkgs.lutris.override {
    # Intercept buildFHSEnv to modify target packages
    buildFHSEnv = args: pkgs.buildFHSEnv (args // {
      multiPkgs = envPkgs:
        let
          # Fetch original package list
          originalPkgs = args.multiPkgs envPkgs;

          # Disable tests for openldap
          customLdap = envPkgs.openldap.overrideAttrs (_: { doCheck = false; });
        in
        # Replace broken openldap with the custom one
        builtins.filter (p: (p.pname or "") != "openldap") originalPkgs ++ [ customLdap ];
    });
  };
})
