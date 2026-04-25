From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris-free
Date: Sat, 25 Apr 2026 14:41:30 +0000
Message-ID: <513245.c4319854191@nixpkgs.nixlore.dev>
In-Reply-To: <513245@nixpkgs.nixlore.dev>
References: <513245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513245#issuecomment-4319854191
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


@claymorwan Yes, it is absolutely possible! I actually stumbled upon this issue while looking for a fix for **Bottles**, but the root cause and the solution are exactly the same.

As @Alxandr noticed, using a global overlay changes the hash for `openldap`, which triggers a massive source rebuild for everything that depends on it (KDE Plasma, GNOME, libvirt, curl, samba, etc.).

To bypass the failing tests **only** for the affected application without rebuilding your entire system, you can intercept the `buildFHSEnv` function and override `openldap` specifically within the app's `multiPkgs` environment.

Here is the snippet for **Lutris** (you can use this directly in your `environment.systemPackages` or `home.packages`):
```nix
(pkgs.lutris.override {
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
})
```
And here is the exact same workaround for **Bottles**, in case anyone else lands here from a search engine:
```nix
(pkgs.bottles.override {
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
})
```
*System context:* Tested and fully working on my setup. Both apps fetch the cached binaries and only compile their FHS environments locally with the patched `openldap`, completely avoiding the dependency hell.

System Info
```text
 - system: "x86_64-linux"
 - host os: Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e
 - version: nix-env (Nix) 2.34.6
```
Hope this helps!
