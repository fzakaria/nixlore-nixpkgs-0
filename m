From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-vinput: init at 2.4.2
Date: Tue, 01 Dec 2026 10:28:15 +0000
Message-ID: <576811.rc4752657295@nixpkgs.nixlore.dev>
In-Reply-To: <576811.rc4744965336@nixpkgs.nixlore.dev>
References: <576811@nixpkgs.nixlore.dev> <576811.rc4744965336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576811#discussion_r4752657295
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-vinput/package.nix b/pkgs/by-name/fc/fcitx5-vinput/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  libopus,
> +  python3,
> +  nix-update-script,
> +  enableLocalAsr ? true,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = if enableLocalAsr then "fcitx5-vinput" else "fcitx5-vinput-lite";

Kept the suffix on the non-default variant, since upstream names the full build `fcitx5-vinput` and the lite one `fcitx5-vinput-lite`:

```nix
pname = "fcitx5-vinput" + lib.optionalString (!enableLocalAsr) "-lite";
```

Also added `fcitx5-vinput-lite` as a top-level attribute so Hydra builds and caches it.
