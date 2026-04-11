From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sat, 11 Apr 2026 03:29:04 +0000
Message-ID: <508608.rc3067524859@nixpkgs.nixlore.dev>
In-Reply-To: <508608.r4093335131@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.r4093335131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3067524859
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-subids/src/main.rs b/pkgs/by-name/ni/nixos-subids/src/main.rs
> @@ -0,0 +1,308 @@
> [...]
> +    let mut args = std::env::args().skip(1).peekable();
> +    let strict = args.next_if(|a| a == "--strict").is_some();
> +    let config_path = args.next().ok_or_else(|| anyhow!("No config provided"))?;
> +    let directory = args.next().unwrap_or_else(|| DEFAULT_DIRECTORY.into());
> +    let config = Config::from_file(config_path)?;
> +
> +    let subuid_path = format!("{directory}/subuid");
> +    let subgid_path = format!("{directory}/subgid");

I know this isn't cross platform but... using `Path` for paths instead of strings can save you headaches down the road.
