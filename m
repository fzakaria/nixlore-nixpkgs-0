From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages: Add command to audit packages
Date: Wed, 17 Sep 2025 22:53:46 +0000
Message-ID: <443737.rc2356954274@nixpkgs.nixlore.dev>
In-Reply-To: <443737@nixpkgs.nixlore.dev>
References: <443737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443737#discussion_r2356954274
X-GitHub-Login: kirillrdy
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

it would be good to get this working without flakes
