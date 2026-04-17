From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] dotnet: april 2026 releases
Date: Fri, 17 Apr 2026 12:37:00 +0000
Message-ID: <504538.rc3100306708@nixpkgs.nixlore.dev>
In-Reply-To: <504538.rc3090723713@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev> <504538.rc3090723713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538#discussion_r3100306708
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -149,12 +149,11 @@ stdenv.mkDerivation {
> [...]
> -    ++ lib.optionals (lib.versionAtLeast version "11") (
> -      [
> -        ./fix-skiperroronprebuilts.patch
> -      ]
> -      ++ lib.optional isDarwin ./fix-cmake-darwin.patch
> -    );
> +    ++ lib.optional (
> +      lib.versionAtLeast version "10" && lib.versionOlder version "10"

Oops.  I broke this when adding the v11 patch.  How did this not blow up? :thinking: 

Edit: oh, it's because of the list/attrset thing you flagged below...
