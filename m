From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsoup-2.74.3: Can't get rid of it after upgrading to 25.11
Date: Mon, 15 Dec 2025 15:15:15 +0000
Message-ID: <471013.c3656195556@nixpkgs.nixlore.dev>
In-Reply-To: <471013@nixpkgs.nixlore.dev>
References: <471013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471013#issuecomment-3656195556
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @IncredibleLaser ,

> You can try the following: `nix why-depends /run/current-system nixpkgs#libsoup_2_4` (or `libsoup_2_4.dev`)

In both cases (with and without '.dev') I get the same error:

```
$ nix why-depends /run/current-system nixpkgs#libsoup_2_4

error:
       … in the condition of the assert statement
         at /nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/lib/customisation.nix:409:15:
          408|             drvPath =
          409|               assert condition;
             |               ^
          410|               drv.${outputName}.drvPath;

       … while evaluating the attribute 'handled'
         at /nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/pkgs/stdenv/generic/check-meta.nix:751:9:
          750|         # or, alternatively, just output a warning message.
          751|         handled = (
             |         ^
          752|           if valid == "yes" then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘libsoup-2.74.3’ in /nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.


       Known issues:
        - libsoup 2 is EOL, with many known unfixed CVEs.
       The last release happened 2023-10-11,
       with few security backports since and no stable release.

       Vulnerabilities likely include (incomplete list):
       - CVE-2025-4948: https://gitlab.gnome.org/GNOME/libsoup/-/issues/449
       - CVE-2025-46421: https://gitlab.gnome.org/GNOME/libsoup/-/issues/439
       - CVE-2025-32914: https://gitlab.gnome.org/GNOME/libsoup/-/issues/436
       - CVE-2025-32913: https://gitlab.gnome.org/GNOME/libsoup/-/issues/435
       ...
```

> I think you can also replace `/run/current-system` with the path to your config in your flake, e.g. `nix why-depends .#myhostname nixpkgs#libsoup_2_4`).

This produces another kind of error, this one:

```
error: flake 'path:/home/acorbi/.config/nixos' does not provide attribute 'packages.x86_64-linux.acb-nixos', 'legacyPackages.x86_64-linux.acb-nixos' or 'acb-nixos'
```

> There's also `nix-store --query --referrers` for showing all paths that depend on a given store path

The store path that gives the error is not related to `libsoup-2.74.3` but to another one that mentions it:

```
error: Package ‘libsoup-2.74.3’ in /nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.
```

Thanks for your help.
