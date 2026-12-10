From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Thu, 10 Dec 2026 08:40:30 +0000
Message-ID: <599980.rc4869593398@nixpkgs.nixlore.dev>
In-Reply-To: <599980.rc4864428425@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev> <599980.rc4864428425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#discussion_r4869593398
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210084030.ULxP-SGOMly81bl9pVRhqg497756jHr_39H9myD3e3M@z>

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -230,6 +230,69 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
> [...]
> +        eprintln!("Not checking switch inhibitors (action = {action})");
> +        return Ok(());
> +    }
> +
> +    let old = read_inhibitors(old_toplevel)?;
> +    let new = read_inhibitors(new_toplevel)?;
> +
> +    eprint!("Checking switch inhibitors...");

ok, it can stay
