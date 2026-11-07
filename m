From: "luvvlyjude" <luvvlyjude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.36.2 -> 0.40.1
Date: Sat, 07 Nov 2026 22:43:03 +0000
Message-ID: <584484.rc4504023254@nixpkgs.nixlore.dev>
In-Reply-To: <584484.patch.3ea5362d2935@nixpkgs.nixlore.dev>
References: <584484@nixpkgs.nixlore.dev> <584484.patch.3ea5362d2935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584484#discussion_r4504023254
X-GitHub-Login: luvvlyjude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3status-rust/package.nix b/pkgs/by-name/i3/i3status-rust/package.nix
> @@ -64,16 +66,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    prePatch = ''
>      substituteInPlace src/util.rs \
> -      --replace "/usr/share/i3status-rust" "$out/share"
> +      --replace "/usr/share" "$out/share"

```suggestion
      --replace-fail "/usr/share" "$out/share"
```

build warns that `--replace` is deprecated and to use `-fail`, `-warn`, or `-quiet` instead.
probably use `--replace-fail` here
