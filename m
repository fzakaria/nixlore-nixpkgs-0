From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Thu, 25 Dec 2025 09:54:23 +0000
Message-ID: <473273.rc2646812321@nixpkgs.nixlore.dev>
In-Reply-To: <473273.rc2645737860@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.rc2645737860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2646812321
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/config.rs b/pkgs/by-name/ni/nixos-init/src/config.rs
> @@ -1,43 +1,44 @@
> [...]
> +        {
> +            anyhow::bail!("The metadata file '{}' does not exist", metadata.display());
> +        }
> 
> -/// Read an optional environment variable
> -fn optional(key: &str) -> Option<String> {
> -    env::var(key).ok()
> +        let reader = BufReader::new(File::open(metadata).context("Failed to open metadata file")?);

Interesting, I didn't know that. I changed it to use `fs::read` now.
