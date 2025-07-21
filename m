From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v-analyzer: init at 0.0.6-unstable-2025-12-26
Date: Mon, 21 Jul 2025 04:04:03 +0000
Message-ID: <425973.rc2218142821@nixpkgs.nixlore.dev>
In-Reply-To: <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
References: <425973@nixpkgs.nixlore.dev> <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425973#discussion_r2218142821
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v-/v-analyzer/package.nix b/pkgs/by-name/v-/v-analyzer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "The @vlang language server, for all your editing needs like go-to-definition, code completion, type hints, and more";
> +    homepage = "https://github.com/vlang/v-analyzer";
> +    changelog = "https://github.com/vlang/v-analyzer/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/vlang/v-analyzer/blob/${finalAttrs.src.rev}/CHANGELOG.md";
```
This way unstable commits won't lead to nonexistent tags
