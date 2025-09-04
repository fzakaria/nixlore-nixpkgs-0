From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: drop, replace with floorp-bin; init at 12.1.4
Date: Thu, 04 Sep 2025 13:43:28 +0000
Message-ID: <439994.rc2322223375@nixpkgs.nixlore.dev>
In-Reply-To: <439994.patch.02794ad4d56a@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev> <439994.patch.02794ad4d56a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994#discussion_r2322223375
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
> @@ -0,0 +1,61 @@
> [...]
> +    addSourcesEntry aarch64-darwin "${parts[0]}" "${parts[1]}"
> +  fi
> +done
> +
> +cat >> "$tmpfile" <<EOF
> +  };
> +}
> +EOF

Why not just use `jq` with a `sources.json` and `lib.importJSON` to perform the update? This seems a bit overengineered...
