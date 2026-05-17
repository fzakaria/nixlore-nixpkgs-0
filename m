From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf*: Fix tests on big-endian again
Date: Sun, 17 May 2026 23:03:59 +0000
Message-ID: <513793.rc3255631161@nixpkgs.nixlore.dev>
In-Reply-To: <513793.patch.654698b382a3@nixpkgs.nixlore.dev>
References: <513793@nixpkgs.nixlore.dev> <513793.patch.654698b382a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513793#discussion_r3255631161
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -82,6 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
>        # entries in `linkarr_upb_AllExts` during test builds.
>        # Context: https://github.com/protocolbuffers/protobuf/issues/21021
>        ./fix-upb-linkarr-sentinel-init.patch
> +
> +      # Fix BoolKeys test on big-endian
> +      # https://github.com/protocolbuffers/protobuf/pull/25862
> +      ./fix-BoolKeys-test-on-be.patch

```suggestion
      ./fix-BoolKeys-test-on-be.patch
      (fetchpatch {
        name = "fix-BoolKeys-test-on-be";
        url = "https://github.com/linux-on-ibm-z/protobuf/commit/02774a2aea957c552383cc6cae43076f5436d867.patch";
        hash = "...";
      })
```
Let's directly fetch the patch from your branch.
