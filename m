From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix timing issues
Date: Sun, 08 Nov 2026 00:22:42 +0000
Message-ID: <583850.rc4504305015@nixpkgs.nixlore.dev>
In-Reply-To: <583850.patch.18fae4b071e6@nixpkgs.nixlore.dev>
References: <583850@nixpkgs.nixlore.dev> <583850.patch.18fae4b071e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583850#discussion_r4504305015
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -70,6 +80,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --zsh <($out/bin/atuin gen-completions -s zsh)
>    '';
> 
> +  # crates/atuin-common/src/secrets.rs sets a `REDACT_BUDGET` of 250ms for release builds

nit: The partial duplication of the comment reads a bit confusing to me, I had to look twice to even realize it's not identical. Could you perhaps rephrase it so the comment mostly references the other?
