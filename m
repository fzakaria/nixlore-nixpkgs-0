From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.118.0 -> 0.121.0
Date: Mon, 13 Apr 2026 07:27:15 +0000
Message-ID: <509068.rc3071447579@nixpkgs.nixlore.dev>
In-Reply-To: <509068.patch.25433dd55cb5@nixpkgs.nixlore.dev>
References: <509068@nixpkgs.nixlore.dev> <509068.patch.25433dd55cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509068#discussion_r3071447579
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -24,18 +25,38 @@
> [...]
> +          substituteInPlace .cargo-checksum.json \
> +            --replace "$oldHash" "$(sha256sum build.rs | cut -d " " -f 1)"
> +        fi
> +      fi
> +
> +      popd
> +    done
> +  '';

I'd suggest something


```suggestion
  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
    substituteInPlace $cargoDepsCopy/*/webrtc-sys-*/build.rs \
      --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
  '';
```

Similar to

https://github.com/NixOS/nixpkgs/blob/f28103dcf04baa363d15fb64d247f3fd5c8ed7c7/pkgs/by-name/ze/zed-editor/package.nix#L116-L119

which also allows to remove the patch
