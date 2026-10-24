From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kavita: improve credential management
Date: Sat, 24 Oct 2026 23:48:17 +0000
Message-ID: <558963.rc4368978780@nixpkgs.nixlore.dev>
In-Reply-To: <558963.rc4174243917@nixpkgs.nixlore.dev>
References: <558963@nixpkgs.nixlore.dev> <558963.rc4174243917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558963#discussion_r4368978780
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -73,6 +73,15 @@
> [...]
>  
> +- Usability of `services.kavita` has been improved:
> +  - Managing secrets or credentials within `services.kavita` has been improved to allow users to load more than 1 secret into the service with
> +    `services.kavita.credentials`.
> +  - `services.kavita.tokenKeyFile` has been renamed to `services.kavita.settings.TokenKey` and accepts a string. The value of
> +    `services.kavita.settings.TokenKey` should be updated with placeholder text, such as `@token_key@`; and re-defined in `services.kavita.credentials`.
> +    Refer to module documentation for more information.
> +  - `services.kavita` now properly links default e-mail templates from upstream via `services.kavita.useDefaultEmailTemplates`. If you already

On second look, just changing the `tmpfiles` rule type from `L+` to `L` will only create symlink if none exists at location (rather than overwrite). Confirmed with nixos vm tests.
