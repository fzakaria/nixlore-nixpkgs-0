From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: workaround the embedded bun - fixes #516857
Date: Thu, 09 Jul 2026 15:22:01 +0000
Message-ID: <532447.rc3552786266@nixpkgs.nixlore.dev>
In-Reply-To: <532447.patch.a38a26b43e64@nixpkgs.nixlore.dev>
References: <532447@nixpkgs.nixlore.dev> <532447.patch.a38a26b43e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532447#discussion_r3552786266
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro-cli/zero-embedded-bun.py b/pkgs/by-name/ki/kiro-cli/zero-embedded-bun.py
> @@ -0,0 +1,91 @@
> [...]
> +    actual = data[bun_start:sha_pos]
> +    if actual != bun_bytes:
> +        sys.stderr.write(
> +            f"bytes at offset {bun_start:#x} do not match extracted bun\n"
> +        )
> +        return 1
> +
> +    sys.stdout.write(

Why not `print`? Why not stderr?
