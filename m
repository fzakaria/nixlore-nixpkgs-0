From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hipfort: apply patch for CMake 4
Date: Sat, 20 Sep 2025 01:53:45 +0000
Message-ID: <444477.rc2365006122@nixpkgs.nixlore.dev>
In-Reply-To: <444477.patch.331182ac629f@nixpkgs.nixlore.dev>
References: <444477@nixpkgs.nixlore.dev> <444477.patch.331182ac629f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444477#discussion_r2365006122
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipfort/default.nix b/pkgs/development/rocm-modules/6/hipfort/default.nix
> @@ -19,6 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-Nks1+0X8bLtZ9HqZXJOtrAWQlJquMH+feuu1stf/9Vo=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "unify-cmake-minimum-version.patch";

I guess it doesn’t really “unify” now, right? I’d probably just call this `[hipfort-]fix-cmake-4.patch` or something. Non‐blocking, though.
