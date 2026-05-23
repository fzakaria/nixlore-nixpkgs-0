From: "fauxmight" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: 8.9.0 -> 9.3.0
Date: Sat, 23 May 2026 15:40:57 +0000
Message-ID: <509428.rc3293047359@nixpkgs.nixlore.dev>
In-Reply-To: <509428.rc3209280414@nixpkgs.nixlore.dev>
References: <509428@nixpkgs.nixlore.dev> <509428.rc3209280414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509428#discussion_r3293047359
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
> @@ -80,17 +130,17 @@ stdenv.mkDerivation (finalAttrs: {
>      addAutoPatchelfSearchPath $out/usr/local/WebullDesktop/plugins/sqldrivers
>      addAutoPatchelfSearchPath $out/usr/local/WebullDesktop/plugins/xcbglintegrations
>  
> -    wrapProgram $out/usr/local/WebullDesktop/WebullDesktop --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}:$out:$out/usr/local/WebullDesktop/platforms:$out/usr/local/WebullDesktop/platformsbearer:$out/usr/local/WebullDesktop/platformsiconengines:$out/usr/local/WebullDesktop/platformsimageformats:$out/usr/local/WebullDesktop/platformsplatforminputcontexts:$out/usr/local/WebullDesktop/platformsplatforms:$out/usr/local/WebullDesktop/platformsposition:$out/usr/local/WebullDesktop/platformsprintsupport:$out/usr/local/WebullDesktop/platformssqldrivers:$out/usr/local/WebullDesktop/platformsxcbglintegrations
> +    wrapProgram $out/usr/local/WebullDesktop/WebullDesktop --prefix LD_LIBRARY_PATH : $out:$out/usr/local/WebullDesktop/platforms:$out/usr/local/WebullDesktop/platformsbearer:$out/usr/local/WebullDesktop/platformsiconengines:$out/usr/local/WebullDesktop/platformsimageformats:$out/usr/local/WebullDesktop/platformsplatforminputcontexts:$out/usr/local/WebullDesktop/platformsplatforms:$out/usr/local/WebullDesktop/platformsposition:$out/usr/local/WebullDesktop/platformsprintsupport:$out/usr/local/WebullDesktop/platformssqldrivers:$out/usr/local/WebullDesktop/platformsxcbglintegrations:${lib.makeLibraryPath finalAttrs.buildInputs}

Originally, this was to force the bundled libs to be used by preference. Some of the bundled libs are subsets of specific build input packages.

If I remember correctly, this did not accomplish what I wished it would. Reverting and testing.

EDIT: Tested this. The issue that I was trying to change by suffix rather than prefix remains unchanged. Reverted to prefixing the build inputs.
