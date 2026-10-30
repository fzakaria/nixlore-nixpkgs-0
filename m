From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: many apps fail on a new Wine prefix as it can no longer initialise OpenGL
Date: Fri, 30 Oct 2026 09:18:46 +0000
Message-ID: <578819.c6519314599@nixpkgs.nixlore.dev>
In-Reply-To: <578819@nixpkgs.nixlore.dev>
References: <578819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578819#issuecomment-6519314599
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright here’s what I did:
I used this snippet of code in my configuration.nix to pin the mesa package from a specific version of nixpkgs, like this:
```
{ config, pkgs, ... }:
let
   pinnedNixpkgs = import (builtins.fetchTarball {
   url = "https://github.com/nixos/nixpkgs/archive/b2433d29596bc700a008ba0c70aa1659e7595b0c.tar.gz"; #hash of some nixpkgs commit
   sha256 = "1j3yy18z36aqswkqwiaz8anhfv2irck88pkwaxhbip7c92gk0a8b"; #run nix-prefetch-url --unpack <url> to find this
 }) { 
   system = "x86_64-linux";
   config = { allowUnfree = true; };
 };
in
{
(…)
  hardware.graphics = {
    enable = true;
   package = pinnedNixpkgs.pkgs.mesa;
  };
```
I had found that the commit b2433d29596bc700a008ba0c70aa1659e7595b0c, which contained mesa 26.2.3, but I don’t think it introduced it, let wine and openrct2 launch just fine, while the commit fec112a6dc807b85247aab6bdbae0aa3e88a677e, which introduced mesa 26.2.4, failed just like before, meaning the breaking change happened between those commits.

I thought this meant it must’ve happened in the time period between the commits, so I tried doing a bisect on mesa itself, by removing the first snippet of code and adding this one in my configuration.nix:
```
  hardware.graphics = { #if you comment out this entire section, it will install the latest mesa
    enable = true;
    package = (pkgs.mesa.overrideAttrs (finalAttrs: previousAttrs: {
      version = "26.2.3-custom";
      src = pkgs.fetchFromGitLab {
        domain = "gitlab.freedesktop.org";
	owner = "mesa";
	repo = "mesa";
	rev = "5b21cc401c88955f333ba7b586220691b3e38d3b";
	hash = "sha256-qtH3MOkDeE5LcW4vkzgiOmAsMPJBdFVzAByOvbYVaYY="; #set this to lib.fakeHash to see the real hash in the error msg
      };
      nativeBuildInputs = (previousAttrs.nativeBuildInputs or []) ++ [ pkgs.cmake ];

  mesonFlags = 
    # 1. Filter out the old unified "vulkan-drivers" flag string entirely
    (builtins.filter 
      (flag: !lib.hasPrefix "-Dvulkan-drivers=" flag) 
      (previousAttrs.mesonFlags or [ ])) 
    
    # 2. Append a brand new "vulkan-drivers" flag generated from a filtered list
    ++ [
      (lib.mesonOption "vulkan-drivers" (
        lib.concatStringsSep "," (builtins.filter (x: x != "virtio") previousAttrs.passthru.vulkanDrivers)
      ))
    ];
    }));
  };
```
As is, this snippet did not originally work, and I had no idea why, so I had included cmake in nativeBuildInputs, as I saw meson say it couldn’t find it. Then I looked closer and noticed it could not build venus-protocol, a runtime dependency for virtio. After some searching, the best thing I could do was removing all mentions of virtio with Gemini, which was done with the AI-looking mesonFlags section. Now this let me compile different mesa versions.

I had then spent some days compiling different commits taken from this page https://gitlab.freedesktop.org/mesa/mesa/-/commits/main?committed_before=2026-09-18&page_size=100 (changing the day sometimes). I was looking through commits between releases of mesa 26.2.3 and 26.2.4, compiling the commit in the middle of the time period I had picked, then putting the commit that didn’t work as the end of the interval, and the commit that did work as the start. (I *think* that’s how bisects are supposed to be done? I’ve never done them before). Well, I would’ve been doing that, except so far *every commit* I had compiled failed in the same way.

Eventually I had checked the commit that added release notes for 26.2.3, and it failed in the same way. Then I tried a random commit a day before 26.2.3’s release, and it also failed in the same way. This can’t be right, because I *know* 26.2.3 works, I am currently running it with the first snippet of code. So I’m thinking a change must’ve been done in nixpkgs itself, I dunno what to do at this point.

Pinging mesa maintainers @K900 @vcunat
