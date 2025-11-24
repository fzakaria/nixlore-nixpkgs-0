From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vicinae:_0.16.8_=E2=86=92_0.16.10,_fix_build_wi?= =?utf-8?q?th_strictDeps?=
Date: Mon, 24 Nov 2025 04:21:08 +0000
Message-ID: <464457.rc2554609297@nixpkgs.nixlore.dev>
In-Reply-To: <464457.rc2554603769@nixpkgs.nixlore.dev>
References: <464457@nixpkgs.nixlore.dev> <464457.rc2554603769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464457#discussion_r2554609297
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -71,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
>      qt6.qtsvg
>      qt6.qtwayland
>      rapidfuzz-cpp
> -    wayland

Huh, you are correct, that dependency is still there. I wonder why it's still showing up correctly in `ldd` and running on my system fine (perhaps it's nix-ld). Regardless, I'll revert this.

Edit: Nope, still shows up correctly in `ldd` and runs fine with nix-ld disabled and this line removed. But wayland ends up in `nix-store --query --references /nix/store/f0xi3gs23yps3xxnfwvm3ljbgr0x0i92-vicinae-0.16.10` anyway, so I don't think it particularly hurts to have it explicitly listed.
