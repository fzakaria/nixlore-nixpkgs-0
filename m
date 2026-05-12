From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 01:54:05 +0000
Message-ID: <512100.rc3223206915@nixpkgs.nixlore.dev>
In-Reply-To: <512100.patch.86cc007b3c38@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.patch.86cc007b3c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3223206915
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix b/pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "${sdkPlatform}-SDK";
> +  inherit version;
> +
> +  src = buildPackages.darwin.xcode;

This depends on Xcode which has an unfree license. Should we also set the license to this package as unfree just in case?
