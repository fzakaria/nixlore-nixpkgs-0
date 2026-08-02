From: "dcunited001" <dcunited001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ndi-6
Date: Sun, 02 Aug 2026 14:53:05 +0000
Message-ID: <437690.c5158672080@nixpkgs.nixlore.dev>
In-Reply-To: <437690@nixpkgs.nixlore.dev>
References: <437690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437690#issuecomment-5158672080
X-GitHub-Login: dcunited001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current hash in nixpkgs git master is actually correct

```nix
{ pkgs, builtins, fetchurl, lib, ... }:
let
  ndiVersion = "6"; # 6.3.2.0
  ndiInstallerName = "Install_NDI_SDK_v${ndiVersion}_Linux";
  ndiFix = pkgs.ndi-6.overrideAttrs (prev: {
    src = (
      pkgs.fetchurl {
        url = "https://downloads.ndi.tv/SDK/NDI_SDK_Linux/${ndiInstallerName}.tar.gz";
        hash = "sha256:f0314f245446defc488b63ceb4689acf1a965aeefdadacb70571bb216a8cc183";
      }
    );
  });
  distroavFix = pkgs.obs-studio-plugins.distroav.override { ndi-6 = ndiFix; };
in
{ programs.obs-studio.plugins = [ distroavFix ]; }
```
