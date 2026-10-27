From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:17:38 +0000
Message-ID: <518105.rc4393662262@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393662262
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  strictDeps = true;
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];

Already mentioned, but both Linux binaries are statically linked Go executables, so `autoPatchelfHook` has nothing to patch.

```suggestion
  nativeBuildInputs = [ installShellFiles ];
```
