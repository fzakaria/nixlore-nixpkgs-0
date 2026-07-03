From: "PartlyAwesome" <PartlyAwesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-desktop: 1.13.0 -> 1.13.3
Date: Fri, 03 Jul 2026 14:25:41 +0000
Message-ID: <523128.c4877227871@nixpkgs.nixlore.dev>
In-Reply-To: <523128@nixpkgs.nixlore.dev>
References: <523128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523128#issuecomment-4877227871
X-GitHub-Login: PartlyAwesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works as intended.

cli checks
```
hayley@main ~> nix build github:r-ryantm/nixpkgs/0e1200be2a9b4e422907bd43defc9d3bf480454e#protonmail-desktop
ProtonMail-desktop-beta.deb> structuredAttrs is enabled
ProtonMail-desktop-beta.deb> trying https://proton.me/download/mail/linux/1.13.3/ProtonMail-desktop-beta.deb
ProtonMail-desktop-beta.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
ProtonMail-desktop-beta.deb>                                  Dload  Upload  Total   Spent   Left   Speed
ProtonMail-desktop-beta.deb> 100 79.43M 100 79.43M   0      0 35.05M      0   00:02   00:02         59.19M
protonmail-desktop> Running phase: unpackPhase
protonmail-desktop> unpacking source archive /nix/store/0dlabh789bafrg80j6f02ngz8vjp9rpp-ProtonMail-desktop-beta.deb
protonmail-desktop> source root is root
protonmail-desktop> setting SOURCE_DATE_EPOCH to timestamp 1781178526 of file "root/usr/lib/proton-mail/Proton
protonmail-desktop> Running phase: patchPhase
protonmail-desktop> Running phase: updateAutotoolsGnuConfigScriptsPhase
protonmail-desktop> Running phase: installPhase
protonmail-desktop> Running phase: fixupPhase
protonmail-desktop> shrinking RPATHs of ELF executables and libraries in /nix/store/xj8zsv5aw8iqh4z2zxzslq0fzln1gfhc-protonmail-desktop-1.13.3
protonmail-desktop> checking for references to /build/ in /nix/store/xj8zsv5aw8iqh4z2zxzslq0fzln1gfhc-protonmail-desktop-1.13.3...
protonmail-desktop> patching script interpreter paths in /nix/store/xj8zsv5aw8iqh4z2zxzslq0fzln1gfhc-protonmail-desktop-1.13.3
protonmail-desktop> stripping (with command strip and flags -S -p) in  /nix/store/xj8zsv5aw8iqh4z2zxzslq0fzln1gfhc-protonmail-desktop-1.13.3/bin
```
```
hayley@main ~> ls -la /nix/store/xj8zsv5aw8iqh4z2zxzslq0fzln1gfhc-protonmail-desktop-1.13.3
total 0
dr-xr-xr-x 1 root root        16 Jan  1  1970 .
drwxrwxr-t 1 root nixbld 8133336 Jul  3 15:20 ..
dr-xr-xr-x 1 root root        22 Jan  1  1970 bin
dr-xr-xr-x 1 root root        80 Jan  1  1970 share
hayley@main ~> ls -la /nix/store/xj8zsv5aw8iqh4z2zxzslq0fzln1gfhc-protonmail-desktop-1.13.3/bin
total 4
dr-xr-xr-x 1 root root  22 Jan  1  1970 .
dr-xr-xr-x 1 root root  16 Jan  1  1970 ..
-r-xr-xr-x 2 root root 511 Jan  1  1970 proton-mail
```
screenshot
https://github.com/user-attachments/assets/df6214d0-4431-44b4-9ca2-7577823bfd29
