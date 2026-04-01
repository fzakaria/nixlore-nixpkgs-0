From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base91: 0.1.0 -> 0.3.2
Date: Wed, 01 Apr 2026 09:19:21 +0000
Message-ID: <504523.rc3020850647@nixpkgs.nixlore.dev>
In-Reply-To: <504523.rc3020736769@nixpkgs.nixlore.dev>
References: <504523@nixpkgs.nixlore.dev> <504523.rc3020736769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504523#discussion_r3020850647
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -1,38 +1,50 @@
> [...]
> +    out_dir=$(find . -path "*/build/base91-cli-*/out" -maxdepth 6 | head -1)
> +    if [ -n "$out_dir" ]; then
> +      install -Dm444 "$out_dir/base91.1" $out/share/man/man1/base91.1
> +      installShellCompletion --cmd base91 \
> +        --bash "$out_dir/base91.bash" \
> +        --zsh "$out_dir/_base91" \
> +        --fish "$out_dir/base91.fish"
> +    fi

Fixed: replaced the silent guard with an explicit `exit 1` when `$out_dir` is empty, then install unconditionally.
