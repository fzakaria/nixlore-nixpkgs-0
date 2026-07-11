From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cider-2: minor fixes and cleanup
Date: Sat, 11 Jul 2026 11:37:58 +0000
Message-ID: <538337.rc3564057898@nixpkgs.nixlore.dev>
In-Reply-To: <538337.rc3562665501@nixpkgs.nixlore.dev>
References: <538337@nixpkgs.nixlore.dev> <538337.rc3562665501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538337#discussion_r3564057898
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
> @@ -53,15 +55,15 @@ stdenv.mkDerivation rec {
>  
>      chmod +x $out/lib/cider/Cider
>  
> -    runHook postInstall
> -  '';
> -
> -  postFixup = ''
>      makeWrapper $out/lib/cider/Cider $out/bin/${pname} \

You're absolutely right, thanks for pointing it out.

PTAL at [d5eb496..5d35a92](https://github.com/NixOS/nixpkgs/compare/d5eb496898369146ead4e900af2686beb8382de6..5d35a9225ddb45b2cf42506214cf810a2aac80b0)

(As described in the corresponding commit's message, strace shows that all these paths are effectively opened on startup.)
