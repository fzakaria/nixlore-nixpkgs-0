From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix hardcoded /usr/bin/which paths
Date: Thu, 11 Dec 2025 13:58:19 +0000
Message-ID: <469894.rc2610694655@nixpkgs.nixlore.dev>
In-Reply-To: <469894.patch.1ed19e33d281@nixpkgs.nixlore.dev>
References: <469894@nixpkgs.nixlore.dev> <469894.patch.1ed19e33d281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469894#discussion_r2610694655
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
> @@ -217,6 +217,14 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
> +    # fix hardcoded paths to /usr/bin/which
> +    substituteInPlace \
> +    src/node/desktop/src/main/detect-r.ts \
> +    src/node/desktop/src/main/gwt-callback.ts \
> +    src/cpp/session/modules/clang/CodeCompletion.cpp \
> +    src/cpp/core/system/PosixSystemTests.cpp \
> +    --replace-fail "/usr/bin/which" "which"

```suggestion
    --replace-fail "/usr/bin/which" "${lib.getExe which}"
```

For even better purity?
