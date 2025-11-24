From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vicinae:_0.16.8_=E2=86=92_0.16.10,_fix_build_wi?= =?utf-8?q?th_strictDeps?=
Date: Mon, 24 Nov 2025 04:14:47 +0000
Message-ID: <464457.rc2554603769@nixpkgs.nixlore.dev>
In-Reply-To: <464457.patch.baa38f15a7fb@nixpkgs.nixlore.dev>
References: <464457@nixpkgs.nixlore.dev> <464457.patch.baa38f15a7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464457#discussion_r2554603769
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -71,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
>      qt6.qtsvg
>      qt6.qtwayland
>      rapidfuzz-cpp
> -    wayland

Really? At least for 0.16.8, it does link against wayland:

```
=> ldd /nix/store/yzgfvvglqi2257lhh9kfzb63qlk856r7-vicinae-0.16.5/bin/.vicinae-wrapped  | grep wayland
        libwayland-client.so.0 => /nix/store/8b3xyfagi3cbb78386n33fa3l7w4jys4-wayland-1.24.0/lib/libwayland-client.so.0 (0x00007f7d7a895000)
        libwayland-cursor.so.0 => /nix/store/8b3xyfagi3cbb78386n33fa3l7w4jys4-wayland-1.24.0/lib/libwayland-cursor.so.0 (0x00007f7d78729000)
```

I don't see there are any commits dropping wayland library.
