From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.24.4 -> 1.26.0
Date: Sun, 24 May 2026 20:02:29 +0000
Message-ID: <523244.rc3295227579@nixpkgs.nixlore.dev>
In-Reply-To: <523244.rc3294786672@nixpkgs.nixlore.dev>
References: <523244@nixpkgs.nixlore.dev> <523244.rc3294786672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523244#discussion_r3295227579
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -269,7 +269,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      (lib.cmakeBool "ABSL_ENABLE_INSTALL" true)
>      # leads to failing builds, which isn't particularly useful for Nixpkgs
> -    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=unused-variable")
> +    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=unused-variable -Wno-error=deprecated -Wno-error=unused-result -Wno-error=sign-compare")

It did not work, but I could reduce the list a little bit.
