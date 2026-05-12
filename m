From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 02:30:20 +0000
Message-ID: <512100.rc3223340860@nixpkgs.nixlore.dev>
In-Reply-To: <512100.rc3223310022@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.rc3223310022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3223340860
X-GitHub-Login: insipx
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

thanks for your review! I'll have to look into content addressable derivations, frankly I didn't know that was possible when making this PR. I'm happy to do that if it speeds things up though, since I do have a CI workflow with xcode that takes 2min to the CI run purely from importing xcode to the nix store
