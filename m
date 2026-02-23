From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: let it find zed-editor
Date: Mon, 23 Feb 2026 13:30:17 +0000
Message-ID: <493253.rc2840879145@nixpkgs.nixlore.dev>
In-Reply-To: <493253.rc2840536707@nixpkgs.nixlore.dev>
References: <493253@nixpkgs.nixlore.dev> <493253.rc2840536707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493253#discussion_r2840879145
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -86,6 +87,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      substituteInPlace packages/script/src/index.ts \
>        --replace-fail 'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
>                       'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
> +
> +    # HACK https://github.com/anomalyco/opencode/issues/14444

I tried using the Zed `Install CLI` on macOS and Linux, and found that it will install a command called `zed` in dir `/usr/local/bin/`. not `/usr/local/bin/zeditor`, just `/usr/local/bin/zed`.
