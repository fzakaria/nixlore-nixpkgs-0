From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages: Add command to audit packages
Date: Thu, 18 Sep 2025 07:17:41 +0000
Message-ID: <443737.rc2357797877@nixpkgs.nixlore.dev>
In-Reply-To: <443737.rc2356954274@nixpkgs.nixlore.dev>
References: <443737@nixpkgs.nixlore.dev> <443737.rc2356954274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443737#discussion_r2357797877
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/audit-ruby-packages b/maintainers/scripts/audit-ruby-packages
> @@ -0,0 +1,29 @@
> [...]
> +  echo "Keeping working directory for debugging: ${work_dir-not set}" >&2
> +  trap - EXIT
> +}
> +trap error ERR
> +
> +work_dir="$(mktemp --directory)"
> +
> +nix eval .#legacyPackages.x86_64-linux --raw --apply '

The same here. It would be good to rewrite the command without using any experimental features (flakes, new cli).
