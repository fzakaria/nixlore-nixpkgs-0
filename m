From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Wed, 09 Dec 2026 23:43:18 +0000
Message-ID: <599980.rc4865375236@nixpkgs.nixlore.dev>
In-Reply-To: <599980.rc4864305805@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev> <599980.rc4864305805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#discussion_r4865375236
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -230,6 +230,69 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
> [...]
> +        })
> +        .collect::<Vec<_>>()
> +        .join("\n");
> +
> +    if diff.is_empty() {
> +        eprintln!(" done");
> +        return Ok(());
> +    }

`eprint` / `eprintln` is what `switch-to-configuration-ng` uses for its progress messages. So to the user, this would look like: 

`Checking switch inhibitors... done`.
