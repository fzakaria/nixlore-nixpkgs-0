From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: patch bug when compiling with nvcc
Date: Fri, 16 Jan 2026 14:58:42 +0000
Message-ID: <480716.rc2698843260@nixpkgs.nixlore.dev>
In-Reply-To: <480716.patch.47faa61dd216@nixpkgs.nixlore.dev>
References: <480716@nixpkgs.nixlore.dev> <480716.patch.47faa61dd216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480716#discussion_r2698843260
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -58,6 +57,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ++ lib.optionals (lib.versionAtLeast version "30") [
> +      # workaround nvcc bug in message_lite.h
> +      # https://github.com/protocolbuffers/protobuf/issues/21542
> +      # Caused by: https://github.com/protocolbuffers/protobuf/commit/8f7aab29b21afb89ea0d6e2efeafd17ca71486a9
> +      #
> +      # A specific consequence of this bug is a test failure when building onnxruntime with cudaSupport
> +      # See https://github.com/NixOS/nixpkgs/pull/450587#discussion_r2698215974
> +      (fetchpatch {

use fetchurl here, since the patch is not dynamically generated (it is just a file in the repository)
