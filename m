From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 15:22:39 +0000
Message-ID: <481927.rc2713062834@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713062834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +  preCheck = ''
> +    # dev.py is required for tests, restore it
> +    mv dev.py.bak $PDFDING_OUT_DIR/core/settings/dev.py
> +
> +    pushd pdfding || exit 1
> +
> +    substituteInPlace backup/tests/test_management.py backup/tests/test_tasks.py \
> +      --replace-fail "Path(__file__).parents[2]" "Path('$PDFDING_OUT_DIR')"

That should probably be done in postPatch
