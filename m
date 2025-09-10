From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: build from source at 17.5.1
Date: Wed, 10 Sep 2025 13:33:15 +0000
Message-ID: <441012.rc2336785338@nixpkgs.nixlore.dev>
In-Reply-To: <441012.rc2336612387@nixpkgs.nixlore.dev>
References: <441012@nixpkgs.nixlore.dev> <441012.rc2336612387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441012#discussion_r2336785338
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/eamodio.gitlens/default.nix b/pkgs/applications/editors/vscode/extensions/eamodio.gitlens/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
> +
> +  src = vsix;
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    unzip $src

Because some vsce logic is needed. Such as
- package files and omit files in `.vscodeignore` .
- validate package.json

and so on.
