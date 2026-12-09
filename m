From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Wed, 09 Dec 2026 21:57:50 +0000
Message-ID: <599980.rc4864274464@nixpkgs.nixlore.dev>
In-Reply-To: <599980.patch.e5a25c36e007@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev> <599980.patch.e5a25c36e007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#discussion_r4864274464
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209215750.XZqtuzeAzNDIHOIUKzTo4qrrUyzlQ9gow0tlHDM1i6A@z>

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1769,7 +1832,9 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
>          .canonicalize()
>          .unwrap_or_else(|_| PathBuf::from("/run/current-system"));
>      let distro_id = required_env("DISTRO_ID")?;
> -    let pre_switch_check = required_env("PRE_SWITCH_CHECK")?;
> +    let pre_switch_check = std::env::var("PRE_SWITCH_CHECK")
> +        .ok()
> +        .filter(|value| !value.is_empty());

The `?` operator isn't there to annoy you. it makes your code more predictable. I want it to stay!
