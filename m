From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Thu, 10 Dec 2026 08:49:26 +0000
Message-ID: <599980.rc4869685258@nixpkgs.nixlore.dev>
In-Reply-To: <599980.rc4864305805@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev> <599980.rc4864305805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#discussion_r4869685258
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210084926.9huJ4R0Syus9F9Bbs6bRUjGqXa-1SyzVn6vE9Mx8KWw@z>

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

Well, if I’m not mistaken, it will boil down to something else:
```nu
Checking switch inhibitors... 
done
```
`eprintln!` inserts a line break before it begins writing. In this case, *ln* stands for *line new*.
