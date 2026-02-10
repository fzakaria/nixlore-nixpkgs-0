From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: prepare the removal of some patches
Date: Tue, 10 Feb 2026 21:38:34 +0000
Message-ID: <488523.rc2790415957@nixpkgs.nixlore.dev>
In-Reply-To: <488523.rc2785083621@nixpkgs.nixlore.dev>
References: <488523@nixpkgs.nixlore.dev> <488523.rc2785083621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488523#discussion_r2790415957
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/env_generator.rs b/pkgs/by-name/ni/nixos-init/src/env_generator.rs
> @@ -0,0 +1,53 @@
> [...]
> +/// generators.
> +fn env_generator_impl() -> Result<()> {
> +    let content = fs::read(CONFIG_PATH).with_context(|| format!("Failed to read {CONFIG_PATH}"))?;
> +    let config: Config = serde_json::from_slice(&content).context("Failed to parse config")?;
> +
> +    let mut buffer = Vec::new();
> +    for (key, value) in config.0 {
> +        writeln!(&mut buffer, "{key}={value}").context("Failed to write to buffer")?;

Done.
