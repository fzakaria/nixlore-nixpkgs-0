From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: 34.1 -> 35.0
Date: Mon, 20 Jul 2026 08:45:39 +0000
Message-ID: <522100.rc3613000093@nixpkgs.nixlore.dev>
In-Reply-To: <522100.patch.6481565e5070@nixpkgs.nixlore.dev>
References: <522100@nixpkgs.nixlore.dev> <522100.patch.6481565e5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522100#discussion_r3613000093
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -65,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
>          hash = "sha256-2/vc4anc+kH7otfLHfBtW8dRowPyObiXZn0+HtQktak=";
>        })
>      ]
> -    ++ lib.optionals (lib.versionAtLeast version "33") [
> +    ++ lib.optionals ((lib.versionAtLeast version "33") && (lib.versionOlder version "35")) [

The second patch in here isn't part of 35.x, applies without issues, and is still needed on BE.

`protobuf_35` on powerpc64-linux:
```
[ RUN      ] MessageTest.Proto2Enum
/build/source/upb/message/test.cc:464: Failure
Value of: std::vector<int32_t>(vals_const, vals_const + size)
Expected: has 6 elements where
element #0 is equal to 0,
element #1 is equal to 15,
element #2 is equal to 12345,
element #3 is equal to -1,
element #4 is equal to 7,
element #5 is equal to 888
  Actual: { 0, 0, 0, -1, 7, 888 }, whose element #1 (0) isn't equal to 15

[  FAILED  ] MessageTest.Proto2Enum (0 ms)
```
Will add it back in #513793…
