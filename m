From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: fix cross-compilation from darwin
Date: Sun, 04 Jan 2026 08:58:02 +0000
Message-ID: <461685.rc2659514997@nixpkgs.nixlore.dev>
In-Reply-To: <461685.rc2659424005@nixpkgs.nixlore.dev>
References: <461685@nixpkgs.nixlore.dev> <461685.rc2659424005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461685#discussion_r2659514997
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
> @@ -111,7 +110,7 @@ stdenv.mkDerivation rec {
>    strictDeps = true;
>  
>    disallowedReferences = lib.optionals withGo [
> -    pkgsBuildHost.go
> +    buildPackages.go

True, and same goes for `buildPackages.stdenv.cc` which was in `depsBuildBuild`.
