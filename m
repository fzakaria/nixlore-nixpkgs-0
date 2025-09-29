From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Mon, 29 Sep 2025 20:31:43 +0000
Message-ID: <447265.rc2389201466@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2389170149@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2389170149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2389201466
X-GitHub-Login: mirkolenz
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

Makes sense, thank you! I implemented both suggestions.
