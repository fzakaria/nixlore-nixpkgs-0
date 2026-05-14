From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaziPlugins: support finalAttrs pattern; yazi{Plugins}: add meta.changelog
Date: Thu, 14 May 2026 18:33:19 +0000
Message-ID: <520106.rc3243466690@nixpkgs.nixlore.dev>
In-Reply-To: <520106.patch.e2b6d8e3f401@nixpkgs.nixlore.dev>
References: <520106@nixpkgs.nixlore.dev> <520106.patch.e2b6d8e3f401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520106#discussion_r3243466690
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
> @@ -62,6 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    meta = {
>      description = "Blazing fast terminal file manager written in Rust, based on async I/O";
>      homepage = "https://github.com/sxyazi/yazi";
> +    changelog = "https://github.com/sxyazi/yazi/releases/tag/v${finalAttrs.version}";

Perhaps it would be nicer to link the changelog file, since the release description redirects there:

```suggestion
    changelog = "https://github.com/sxyazi/yazi/blob/${finalAttrs.passthru.srcs.code_src.rev}/CHANGELOG.md";
```

Note that I've used `finalAttrs.passthru.srcs.code_src.rev` such that in case we change to an unstable release, the changelog will not break and we can still see unreleased changes.
