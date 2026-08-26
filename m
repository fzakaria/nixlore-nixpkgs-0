From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npb: init at 1.0.0
Date: Wed, 26 Aug 2026 12:53:20 +0000
Message-ID: <556676.rc3862892093@nixpkgs.nixlore.dev>
In-Reply-To: <556676.patch.2f364bf63082@nixpkgs.nixlore.dev>
References: <556676@nixpkgs.nixlore.dev> <556676.patch.2f364bf63082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556676#discussion_r3862892093
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    completion_tmp_dir="$(mktemp -d --tmpdir)"
> +    args=()
> +    for shell in bash fish zsh; do
> +        "$out"/bin/npb --completions "$shell" > "$completion_tmp_dir"/"$shell"
> +        args+=("--$shell" "$completion_tmp_dir"/"$shell")
> +    done
> +    installShellCompletion --cmd npb "''${args[@]}"
> +  '';

imo this is more complex and harder to read than just typing out the full command, but not a blocker
