From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] guileImportsCheckHook: init and convert various
Date: Sat, 12 Sep 2026 23:21:58 +0000
Message-ID: <562657.rc3997974801@nixpkgs.nixlore.dev>
In-Reply-To: <562657.patch.3564c9c95b13@nixpkgs.nixlore.dev>
References: <562657@nixpkgs.nixlore.dev> <562657.patch.3564c9c95b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562657#discussion_r3997974801
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/guileImportsCheckHook.section.md b/doc/hooks/guileImportsCheckHook.section.md
> @@ -0,0 +1,25 @@
> [...]
> +  guileImportsCheckHook,
> +  # ...
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  # ...
> +
> +  nativeBuildInputs = [ guileImportsCheckHook ];

Does this check require that `buildPlatform.canExecute hostPlatform`? If yes, perhaps adapt the hook to either skip the check for cross builds, or use an emulator?
