From: "andi242" <andi242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: google drive broken in unstable (25.11)
Date: Fri, 29 Aug 2025 06:01:01 +0000
Message-ID: <438121.c3235823238@nixpkgs.nixlore.dev>
In-Reply-To: <438121@nixpkgs.nixlore.dev>
References: <438121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438121#issuecomment-3235823238
X-GitHub-Login: andi242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for the quick answer!
If I understand correctly the options to reenable it could be overridden, right?

Since I am really bad at understanding overlays, how would I do this?
In my flake I tried...
```nix
nixpkgs.overlays = [
    (final: prev: {
      gvfs = prev.gvfs.override {
        googleSupport = true;
        gnomeSupport = true;
      };
    })
];
```
but that causes inf. recursion.

/edit

I got it working with...
```nix
  nixpkgs.overlays = [
    (final: prev: {
      gnome = prev.gnome.overrideScope (gfinal: gprev: {
        gvfs = gprev.gvfs.override {
          googleSupport = true;
          gnomeSupport = true;
        };
      });
    })
```
from the https://nixos.wiki/wiki/Overlays#Overriding_a_package_inside_a_scope example.

had to add this to my flake.nix config, because of insecure package.
```nix
          permittedInsecurePackages = [
            "libsoup-2.74.3"
          ];
```
This is not recommended, though! that libsoup version seems to be having some serious security issues.

I am just using this to migrate from gdrive to nextcloud :)
