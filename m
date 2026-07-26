From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sun, 26 Jul 2026 22:22:28 +0000
Message-ID: <510342.rc3653567824@nixpkgs.nixlore.dev>
In-Reply-To: <510342.patch.485afcd84423@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.patch.485afcd84423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3653567824
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
> @@ -0,0 +1,346 @@
> [...]
> +    let args = Args::parse()?;
> +
> +    fs::create_dir_all(&args.directory)
> +        .with_context(|| format!("creating {}", args.directory.display()))?;
> +    fs::create_dir_all(USERBORN_STATE).with_context(|| format!("creating {USERBORN_STATE}"))?;
> +
> +    import_ids(&args)?;
> +    synthesise_previous_config()?;

This should only be done if mutableUsers = true, right?
