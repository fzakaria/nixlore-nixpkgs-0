From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Tue, 03 Feb 2026 09:12:24 +0000
Message-ID: <466747.rc2758043189@nixpkgs.nixlore.dev>
In-Reply-To: <466747.rc2713341355@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev> <466747.rc2713341355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2758043189
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbit_manage/package.nix b/pkgs/by-name/qb/qbit_manage/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +          ''
> +            export HOME=$TMPDIR # Needed since qbit-manage creates config files in home dir
> +            outver="$(qbit-manage --version)"
> +            echo "$outver" | grep -q "${version}" \
> +              || (echo "Version mismatch: $outver" >&2; exit 1)
> +            touch $out
> +          '';
> +    };

Done. I originally thought this wouldn't work since I have to set $HOME but I found a workaround.
