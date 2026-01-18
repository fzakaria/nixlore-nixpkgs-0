From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: iserv-proxy fixes for pkgsCross.ucrt64
Date: Sun, 18 Jan 2026 20:27:53 +0000
Message-ID: <479902.rc2702701778@nixpkgs.nixlore.dev>
In-Reply-To: <479902.patch.a4e653d56fe2@nixpkgs.nixlore.dev>
References: <479902@nixpkgs.nixlore.dev> <479902.patch.a4e653d56fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479902#discussion_r2702701778
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -123,6 +123,9 @@ rec {
>      patches = [
>        # Also look for root certificates at $NIX_SSL_CERT_FILE
>        ./cert-path.patch
> +
> +      # Backported https://gitlab.winehq.org/wine/wine/-/merge_requests/9917
> +      ./accept-dlls-from-device-paths.patch

It might make sense to have this highly specific commit done as a separate PR, but for now including it here for review's sake since
1) This error can't be reached without earlier commits
2) The errors fixed by later commits can't be reached without it
