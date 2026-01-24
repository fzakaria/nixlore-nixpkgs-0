From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Sat, 24 Jan 2026 07:12:05 +0000
Message-ID: <482651.rc2723827260@nixpkgs.nixlore.dev>
In-Reply-To: <482651.patch.710be23bf524@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev> <482651.patch.710be23bf524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#discussion_r2723827260
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isElf) [ autoPatchelfHook ]

Using `autoPatchelfHook` will somehow corrupt this binary so that it behaves like `bun` instead of `claude`. I am pretty sure there should be a way to fix that, but my bun-fu is limited. Instead, manually `patchelf` it with `glibc` worked for me: https://github.com/nixvital/ml-pkgs/blob/main/gen-ai/claude-code-bin/package.nix (this is based on your packaging).
