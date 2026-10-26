From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uniffi-bindgen: init at 0.32.2
Date: Mon, 26 Oct 2026 13:50:18 +0000
Message-ID: <572064.rc4377949055@nixpkgs.nixlore.dev>
In-Reply-To: <572064.patch.a65e70c1a929@nixpkgs.nixlore.dev>
References: <572064@nixpkgs.nixlore.dev> <572064.patch.a65e70c1a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572064#discussion_r4377949055
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uniffi-bindgen/package.nix b/pkgs/by-name/un/uniffi-bindgen/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Multi-language bindings generator for Rust";
> +    homepage = "https://mozilla.github.io/uniffi-rs";
> +    changelog = "https://github.com/mozilla/uniffi-rs/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/mozilla/uniffi-rs/releases/tag/${finalAttrs.src.tag}";
```

The `v` prefix stays in `src.tag`. Do not add another prefix before `${finalAttrs.src.tag}`.

Both expressions produce the same URL for the current source. However, using `finalAttrs.src`.tag ties the changelog directly to the tag used to fetch that source. If upstream changes its tag format, updating `src.tag` will also update the changelog URL, keeping both references consistent.
