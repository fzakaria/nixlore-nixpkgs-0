From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: workaround the embedded bun - fixes #516857
Date: Thu, 09 Jul 2026 15:25:04 +0000
Message-ID: <532447.rc3552807570@nixpkgs.nixlore.dev>
In-Reply-To: <532447.patch.a38a26b43e64@nixpkgs.nixlore.dev>
References: <532447@nixpkgs.nixlore.dev> <532447.patch.a38a26b43e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532447#discussion_r3552807570
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro-cli/zero-embedded-bun.py b/pkgs/by-name/ki/kiro-cli/zero-embedded-bun.py
> @@ -0,0 +1,91 @@
> [...]
> +and writes the embedded bun.sha256, the embedded bun bytes are never
> +extracted to disk and are dead weight inside kiro-cli-chat. We zero them
> +out so they compress to nothing in the binary cache.
> +
> +Usage:
> +  zero-embedded-bun.py <kiro-cli-chat> <extracted_bun> <bun.sha256_file>
> +
> +The bun.sha256 string is unique inside kiro-cli-chat, so we use it as a

> The bun.sha256 string is unique inside kiro-cli-chat

Is it? Did upstream guarantee you that? Or are you just praying that they'll never break that assumption?
