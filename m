From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Mon, 16 Mar 2026 21:27:00 +0000
Message-ID: <500513.rc2943063983@nixpkgs.nixlore.dev>
In-Reply-To: <500513.patch.d8a7f344d2d9@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.patch.d8a7f344d2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2943063983
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -25,55 +25,60 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> +  passthru = {
> +    tests.nixos = lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux nixosTests.ntpd-rs;
>      updateScript = nix-update-script { };
>    };
>  
>    meta = {
> +    changelog = "https://github.com/pendulum-project/ntpd-rs/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/pendulum-project/ntpd-rs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```

(DRY: avoid the `v` prefix)
