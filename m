From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Wed, 09 Dec 2026 22:00:41 +0000
Message-ID: <599980.rc4864305805@nixpkgs.nixlore.dev>
In-Reply-To: <599980.patch.e5a25c36e007@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev> <599980.patch.e5a25c36e007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#discussion_r4864305805
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209220041.N9-6s9kUa3lFN9dny4Bkojeyso6sI9GBwih5coVQHqY@z>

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

If it's done, it isn't a Error. Despite: What is done?
