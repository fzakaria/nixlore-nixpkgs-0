From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Mon, 28 Sep 2026 09:49:55 +0000
Message-ID: <553148.c5867531280@nixpkgs.nixlore.dev>
In-Reply-To: <553148@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#issuecomment-5867531280
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On my aarch64-linux NixOS machine I have downloaded the package.nix file from this PR and updated my overlays.nix file to pull it in, added widevine-cdm to the list of allowed unfree packages and then completed a nixos-rebuild of my flake based system. It successfully builds and my nix store then contains the widevine-cdm-152.0.7977.82 package. When I inspect the contents of this nix store path I see it contains "share/google/chrome/WidevineCdm/LICENCE", "share/google/chrome/WidevineCdm/manifest.json" and "share/google/chrome/WidevineCdm/_platform_specific/linux_arm64/libwidevinecdm.so".
> 
> In order to test this further I need to work out how to tell Firefox about where to find widevine!

Update on trying to use this new widevine with Firefox:

My existing way I get widevine uses "environment.sessionVariables.MOZ_GMP_PATH = [ "${pkgs.widevine}/gmp-widevinecdm/system-installed" ];" to tell Firefox where to find widevine which has worked for several years.

I tried setting "environment.sessionVariables.MOZ_GMP_PATH = [ "${pkgs.widevine-cdm}/share/google/chrome/WidevineCdm" ];" restarted machine, opened FIrefox and tried to play widevine protected content Firefox tells me "The WideVineCdm plugin has crashed"

Any ideas on correct way to integrate widevine with Firefox?
