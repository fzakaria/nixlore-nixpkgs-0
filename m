From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Sun, 11 Jan 2026 18:02:05 +0000
Message-ID: <473273.rc2679992947@nixpkgs.nixlore.dev>
In-Reply-To: <473273.rc2679968089@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.rc2679968089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2679992947
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/Cargo.toml b/pkgs/by-name/ni/nixos-init/Cargo.toml
> @@ -7,6 +7,9 @@ edition = "2024"
>  anyhow = "1.0.98"
>  log = "0.4.27"
>  env_logger = { version = "0.11.8", default-features = false }
> +serde = { version = "1.0.228", features = ["derive"] }
> +serde_json = "1.0.145"
> +bootspec = "2.0.0"

You mean we parse the json ourselves without the bootspec crate? I think the bootspec crate is pretty lightweight and only adds a single extra dependency to nixos-init, so I'm inclined to say it's better to use it and not have to reimplement the different types to parse the bootspec file. But if you feel strongly about it, I don't mind copying over the types either.
