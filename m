From: "Mr-Banana-Egg" <Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Fri, 23 Oct 2026 15:53:10 +0000
Message-ID: <492094.c6368958439@nixpkgs.nixlore.dev>
In-Reply-To: <492094@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#issuecomment-6368958439
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello all, the pr will probably not be merged any time soon (while being a completely functional package) due to this I will show you how to get this on your system(see `Simple step by step example to get gtk-nocsd =)` section if you don't know how to add gtk-nocsd to your configuration from the snippet below.
```
let
gtk-nocsd = pkgs.stdenv.mkDerivation rec {
  pname = "gtk-nocsd";
  version = "4.8";

  src = pkgs.fetchFromGitea {
    domain = "codeberg.org";
    owner = "MorsMortium";
    repo = "GTK-NoCSD";
    tag = version;
    hash = "sha256-ZFKTHPolSMWQd03LzHB/n6SdvNQy+NBRAxMQLGgZNOg=";
  };

  nativeBuildInputs = with pkgs; [
    pkg-config
  ];

  buildInputs = with pkgs; [
    libadwaita
    glib
  ];

  makeFlags = [
    "DESTDIR=$(out)"
    "PREFIX=" # don't prepend /usr/local to paths
    "NOOPT=1" # don't install /opt symlink flatpak workaround, which has no use with Nix
    "NODOC=1" # don't install examples for a system-wide installation using profile.d files
  ];

  postFixup = ''
    patchelf --add-rpath \
      ${
        pkgs.lib.makeLibraryPath [
          pkgs.glib
          pkgs.libadwaita
        ]
      } \
      "$out/lib/libgtk-nocsd.so.0"
  '';

};
in
{
 environment.sessionVariables.LD_PRELOAD = "${gtk-nocsd}/lib/libgtk-nocsd.so.0";
  environment.systemPackages = [ gtk-nocsd ]; #Do not add this literally, just add gtk-nocsd to environment.systemPackages.
}
```Simple step by step example to get gtk-nocsd =)
To add this to you configuration simply copy the `let` `in` statement and paste it before your configuration starts.
E.g.
```
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: 
#Paste let in statement here!!
{
```
Next In the main block paste `environment.sessionVariables.LD_PRELOAD = "${gtk-nocsd}/lib/libgtk-nocsd.so.0";` any where and add `gtk-nocsd` to `environment.systemPackages`.
E.g.
```
environment.sessionVariables.LD_PRELOAD = "${gtk-nocsd}/lib/libgtk-nocsd.so.0"; #<- add here if you don't know where to put it.
environment.systemPackages = with pkgs; [
      vlc # You do not need to add this
      # other packages    
      gtk-nocsd # <- add this here
      # other packages
     zoxide # You do not need to add this
    ];
```
That is all rebuild your system and all applications should use gtk-nocsd.

There are cleaner ways to add this like using nix-overlays but to ensure compatibility and simplicity a simple `let` `in` statement will do.

Each statement's role:

* The `let` `in` statment declares the package (do not worry about this).
* The `environment.sessionVariables.LD_PRELOAD = "${gtk-nocsd}/lib/libgtk-nocsd.so.0";` will make sure all programs will load gtk-nocsd on start do not remove this as no programs will run with gtk-nocsd, I would not recommend using this for one program only because for non-gtk application the library will not fully load so it will not mess up non-gtk guis, clis and tuis and it works with all gtk applications tested and it takes more effort to target one application.
* The `gtk-nocsd` in `environment.systemPackages` makes sure that the `environment.sessionVariables.LD_PRELOAD = "${gtk-nocsd}/lib/libgtk-nocsd.so.0";` can use the gtk-nocsd package.
