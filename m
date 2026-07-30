From: "isti115" <isti115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Thu, 30 Jul 2026 11:25:34 +0000
Message-ID: <546204.c5130228622@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5130228622
X-GitHub-Login: isti115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ARitz-Cracker Please forgive my limited / surface level understanding of this, but shouldn't something like the following work as well in a `shell.nix` file?
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  nativeBuildInputs = [ pkgs.firefox ];
  XDG_DATA_DIRS = pkgs.lib.makeSearchPath "share" [ pkgs.gsettings-desktop-schemas pkgs.gtk3 ];
}
```
Interestingly enough the environmental variable doesn't seem to change at all using the above, which I can work around by setting it in a `shellHook` instead, but that doesn't solve the original issue of the missing text for me either.
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  nativeBuildInputs = [ pkgs.firefox ];
  shellHook = ''
    export XDG_DATA_DIRS="\
    ${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:\
    ${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}:\
    $XDG_DATA_DIRS"
  '';
}
```
