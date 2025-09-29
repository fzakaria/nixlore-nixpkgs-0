From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Mon, 29 Sep 2025 20:25:23 +0000
Message-ID: <447265.rc2389187959@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2389169136@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2389169136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2389187959
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -1,63 +1,102 @@
> [...]
> -  nodejs_20,
> -  writableTmpDirAsHomeHook,
> +  stdenvNoCC,
> +  fetchurl,
> +  autoPatchelfHook,
>    versionCheckHook,
> +  writableTmpDirAsHomeHook,
> +  makeWrapper,

The first one creates a script using bash, while the second use a compiled C code. The manual recommend using `makeBinaryWrapper`. `makeBinaryWrapper` offers also a better compatibility with Darwin platforms.
