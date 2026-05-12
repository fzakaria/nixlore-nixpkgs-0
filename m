From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 02:11:14 +0000
Message-ID: <512100.rc3223287550@nixpkgs.nixlore.dev>
In-Reply-To: <512100.rc3223206915@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.rc3223206915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3223287550
X-GitHub-Login: reckenrode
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

The Xcode package already has its license set to unfree, which should cover that.

The license on `apple-sdk` could be set conditionally based on iOS using `xcode.meta.license`, but it’s deliberate (based on historical practice in Nixpkgs for SDK frameworks) that it’s absent on macOS. On macOS, the SDK is not sourced from Xcode (or else we’d have access to several tools that we’re missing). https://github.com/NixOS/nixpkgs/pull/477742 has some discussion the last time adding the license was to the package was tried.
