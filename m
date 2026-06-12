From: "drkwolf" <drkwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-ocl: fails to build due to src download being unavailable
Date: Fri, 12 Jun 2026 00:16:11 +0000
Message-ID: <473244.c4686201835@nixpkgs.nixlore.dev>
In-Reply-To: <473244@nixpkgs.nixlore.dev>
References: <473244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473244#issuecomment-4686201835
X-GitHub-Login: drkwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had the same error while upgrading to 26.05
here's a quick fix:

```nix
# intel-ocl-overlay-bug.nix
{ config, pkgs, lib, ... }:
{
nixpkgs.overlays = [(
  final: prev: {
	  intel-ocl = prev.intel-ocl.overrideAttrs (oldAttrs: {
	    # Update version to match the new release
	    version = "5.0-63503";  # Same version, but you might want to change if different
	    
	    src = prev.fetchzip {
	      # New URL from GitHub releases
	      urls = [
		"https://github.com/gnull/intel-ocl/releases/download/5.0-63503/SRB5.0_linux64.zip"
	      ];
	      # IMPORTANT: Replace with the actual SHA256 after downloading
	      sha256 = "sha256-4qaX7wTqxKSrRWeQv1Zrs6eTT0fKJ6g9QBFocugwd2E=";
	      stripRoot = false;
	    };
	  });
  }
  )];
}
```
