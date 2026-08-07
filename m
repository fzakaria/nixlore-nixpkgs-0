From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Fri, 07 Aug 2026 14:41:28 +0000
Message-ID: <550046.rc3736550825@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.24673210d004@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.24673210d004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3736550825
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,316 @@
> [...]
> +        ExecStart = pkgs.writeShellScript "greenlight-seeder" ''
> +          set -o errexit -o pipefail -o nounset
> +          shopt -s inherit_errexit
> +
> +          # Auto-migrate on first run or if the package has changed
> +          versionFile="${cfg.stateDir}/src-version"
> +          version=$(cat "$versionFile" 2>/dev/null || echo 0)
> +          #export SECRET_KEY_BASE=$(cat $SECRET_KEY_BASE_FILE)

remove comment
