From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plezy: add opt-in workaround for aarch64-linux 16K page size bug
Date: Thu, 14 May 2026 14:56:32 +0000
Message-ID: <519986.rc3242217866@nixpkgs.nixlore.dev>
In-Reply-To: <519986.patch.3a43b7e82e69@nixpkgs.nixlore.dev>
References: <519986@nixpkgs.nixlore.dev> <519986.patch.3a43b7e82e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519986#discussion_r3242217866
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
> @@ -102,6 +104,26 @@ let
>        substituteInPlace linux/CMakeLists.txt \
>          --replace-fail "URL https://github.com/simdutf/simdutf/releases/download/v6.4.2/singleheader.zip" \
>                         "URL file://${simdutf}"
> +    ''
> +    + lib.optionalString use16kPagesizeWorkaround ''

Since problem is aarch64-linux specific can we enable this by default by gating this entire block with:

```
lib.optionalString (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) "....."
```

Are there any hidden cons that could happen?
