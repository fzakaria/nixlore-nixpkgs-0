From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cider-2: minor fixes and cleanup
Date: Sat, 11 Jul 2026 00:24:52 +0000
Message-ID: <538337.rc3562665501@nixpkgs.nixlore.dev>
In-Reply-To: <538337.patch.5d35a9225ddb@nixpkgs.nixlore.dev>
References: <538337@nixpkgs.nixlore.dev> <538337.patch.5d35a9225ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538337#discussion_r3562665501
X-GitHub-Login: SuperSandro2000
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

I think we double wrap here. Please disable the automatic wrapping and add the gappsWrapperArgs here manually
