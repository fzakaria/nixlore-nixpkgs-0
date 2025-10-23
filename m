From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Thu, 23 Oct 2025 17:55:45 +0000
Message-ID: <451846.rc2456475755@nixpkgs.nixlore.dev>
In-Reply-To: <451846.patch.d8f52244e2dc@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev> <451846.patch.d8f52244e2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#discussion_r2456475755
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -105,6 +97,7 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
>      "-DCMAKE_SKIP_BUILD_RPATH=ON"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

```suggestion
```
This won't fail if upstream change the minimum version so adding this to `patches` is preferred:
```
  patches = [
    (fetchpatch {
      name = "cmake4-fix.patch";
      url = "https://github.com/Mudlet/Mudlet/commit/933f2551fe3084f0fad6d8b971c6176fe154d8d7.patch?full_index=1";
      hash = "sha256-MElSRhTaT1a5r/Pz3e7MTrzq0krjdspgW0woAB2C8jc=";
    })
  ];
```
During future updates/fixes it can be removed when needed, for now it should be fine. Build completed successfully here using it.
