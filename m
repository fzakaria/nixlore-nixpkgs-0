From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] command-code: init at 1.19.0
Date: Mon, 03 Aug 2026 11:56:21 +0000
Message-ID: <548781.rc3703652658@nixpkgs.nixlore.dev>
In-Reply-To: <548781.patch.e18db7b9facd@nixpkgs.nixlore.dev>
References: <548781@nixpkgs.nixlore.dev> <548781.patch.e18db7b9facd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548781#discussion_r3703652658
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-code/package.nix b/pkgs/by-name/co/command-code/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    url = "https://registry.npmjs.org/command-code/-/command-code-${finalAttrs.version}.tgz";
> +    hash = "sha256-cqi8dvR0+WX3YQqvsXGpTy6KlwFwrKy5WfGO9EUynNc=";
> +  };
> +
> +  postPatch = ''
> +    cp ${./package.json} package.json
> +    cp ${./package-lock.json} package-lock.json
> +  '';

Not sure if we need this or if it would be better to just compare the upstream hash without copying the files
