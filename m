From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sun, 02 Aug 2026 00:37:47 +0000
Message-ID: <510342.rc3697052427@nixpkgs.nixlore.dev>
In-Reply-To: <510342.patch.485afcd84423@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.patch.485afcd84423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3697052427
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
> @@ -0,0 +1,346 @@
> [...]
> +        .with_context(|| format!("creating {}", args.directory.display()))?;
> +
> +    import_ids(&args)?;
> +
> +    // Creating userborn's state directory marks the import as done. Only
> +    // create it after a successful import so failed runs are retried on
> +    // the next boot.
> +    fs::create_dir_all(USERBORN_STATE).with_context(|| format!("creating {USERBORN_STATE}"))?;

Do we need to set modes on these dirs we create?
