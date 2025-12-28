From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseprite: 1.3.13 -> 1.3.16.1
Date: Sun, 28 Dec 2025 22:04:19 +0000
Message-ID: <474744.rc2649955517@nixpkgs.nixlore.dev>
In-Reply-To: <474744.patch.a586917cd143@nixpkgs.nixlore.dev>
References: <474744@nixpkgs.nixlore.dev> <474744.patch.a586917cd143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474744#discussion_r2649955517
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia-aseprite/update.sh b/pkgs/by-name/sk/skia-aseprite/update.sh
> @@ -32,16 +32,22 @@ update_deps() {
> [...]
> +EOF
> +    # Avoid accidentally pulling in submodules during fetch.
> +    if [[ $name == angle2 ]]; then
> +      printf '    fetchSubmodules = false;\n'
> +    fi
> +    cat <<'EOF'
>    };
>  EOF

Maybe we could just do `echo '  };'` here? It seems silly to do a heredoc for a single line.
