From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Sun, 31 Aug 2025 10:27:36 +0000
Message-ID: <436806.rc2312393294@nixpkgs.nixlore.dev>
In-Reply-To: <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2312393294
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  lockFile = writeText "package-lock.json" (
> +    builtins.toJSON {
> +      depends = fauLock.depends ++ partialLock.depends;
> +    }
> +  );
> +in
> +buildNimPackage' (finalAttrs: {
> +  inherit lockFile;

Probably better build fau and animdustry with the same merged lockfile. Extra dependencies shouldn't increase the runtime closure.
Put all the Nix code into one `package.nix` file to reduce the attack surface for reviewers.
