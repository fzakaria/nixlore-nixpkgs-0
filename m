From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Sat, 07 Mar 2026 16:26:17 +0000
Message-ID: <497181.rc2900018454@nixpkgs.nixlore.dev>
In-Reply-To: <497181.patch.624509126271@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev> <497181.patch.624509126271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#discussion_r2900018454
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  meta = {
> +    description = "The Pkl Language Server";
> +    homepage = "https://github.com/apple/pkl-lsp";
> +    changelog = "https://pkl-lang.org/lsp/current/CHANGELOG.html#release-${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ryota2357 ];
> +    mainProgram = "pkl-lsp";
> +    platforms = lib.platforms.all;

This doesn't seem accurate (https://github.com/apple/pkl-lsp/blob/e546ce66340d0a2a40fad9299503584c27ccefba/buildSrc/src/main/kotlin/BuildInfo.kt#L44-L48)

```suggestion
    platforms = lib.lists.intersectLists (lib.platforms.x86_64 ++ lib.platforms.aarch64) jdk.meta.platforms;
```
