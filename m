From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Tue, 28 Jul 2026 14:30:09 +0000
Message-ID: <510342.rc3666405030@nixpkgs.nixlore.dev>
In-Reply-To: <510342.rc3653567824@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.rc3653567824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3666405030
X-GitHub-Login: r-vdp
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

See below.
