From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.29.2 -> 0.30.0
Date: Tue, 10 Nov 2026 16:57:02 +0000
Message-ID: <585536.rc4527870184@nixpkgs.nixlore.dev>
In-Reply-To: <585536.patch.109c92c77d85@nixpkgs.nixlore.dev>
References: <585536@nixpkgs.nixlore.dev> <585536.patch.109c92c77d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585536#discussion_r4527870184
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -47,22 +49,76 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      repo = "mediaremote-adapter";
> +      rev = "0e82bf1c44ec39554fbfc402ec88a48c6ae2a0fd";
> +      hash = "sha256-1bbSKIBKptGSWq5ioeLYKQVhzxcJQk68p+0j2PO63JY=";
> +    };
> +    postPatch = ''
> +      substituteInPlace CMakeLists.txt \
> +        --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64")' ""
> +      sed -i '/^add_custom_command($/,/^$/d' CMakeLists.txt

```suggestion
      substituteInPlace CMakeLists.txt \
        --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64")' "" \
        --replace-fail "COMMAND codesign" "COMMAND true"
```
