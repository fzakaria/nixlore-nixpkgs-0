From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Mon, 29 Sep 2025 20:30:08 +0000
Message-ID: <447265.rc2389198307@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2389170149@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2389170149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2389198307
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -1,63 +1,102 @@
> [...]
> +  dontStrip = true;
>  
> -  dontNpmBuild = true;
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ]
> +  ++ (lib.optional (!stdenvNoCC.isDarwin) autoPatchelfHook);

This is an opinionated comment but... let me make my point.

I usually use `lib.optionals` when the attribute I deal with is a list. Using `lib.optionals` over `lib.optional` makes the brackets explicit. It's easier for newcomers and I personally find it syntactically nicer.
