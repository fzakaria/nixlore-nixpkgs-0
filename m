From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 02:19:18 +0000
Message-ID: <512100.rc3223310022@nixpkgs.nixlore.dev>
In-Reply-To: <512100.patch.86cc007b3c38@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.patch.86cc007b3c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3223310022
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix b/pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix
> @@ -0,0 +1,41 @@
> [...]
> +{
> +  sdkPlatform,
> +  version,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "${sdkPlatform}-SDK";
> +  inherit version;

Should we add `__contentAddressed = true;` to allow recreating this derivations from a globally installed version of Xcode? On many CI platforms Xcode is already available globally in the builder images (on [GitHub Actions every Xcode version is located on a different path](https://github.com/actions/runner-images/blob/main/images/macos/macos-15-arm64-Readme.md#xcode) so reproducibility won't be a problem). Adding Xcode to Nix store manually takes too long and building this derivation outside the store will be very quick. With a content addressable derivation I can imagine copy pasting the install phase from here in a custom script which depends on global Xcode and just adds the result to the store.
