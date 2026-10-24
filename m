From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zed-editor: 1.3.6 -> 1.25.3
Date: Sat, 24 Oct 2026 14:04:04 +0000
Message-ID: <578246.rc4367355302@nixpkgs.nixlore.dev>
In-Reply-To: <578246.patch.9ce9f0edcf6a@nixpkgs.nixlore.dev>
References: <578246@nixpkgs.nixlore.dev> <578246.patch.9ce9f0edcf6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578246#discussion_r4367355302
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -231,6 +246,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    useNextest = true;
>  
> +  checkFlags = [
> +    # GPUI debug selectors are disabled in release builds, so this UI test
> +    # cannot look up the footer's bounds.
> +    # https://github.com/zed-industries/zed/issues/65611
> +    "--skip"
> +    "watcher_debug::tests::tabs_separate_rows_and_keep_footer_visible"

```suggestion
    "--skip=watcher_debug::tests::tabs_separate_rows_and_keep_footer_visible"
```
nit
