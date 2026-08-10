From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moji: init at 0.7.0
Date: Mon, 10 Aug 2026 11:20:57 +0000
Message-ID: <550663.rc3748996052@nixpkgs.nixlore.dev>
In-Reply-To: <550663.patch.5c66f12191cb@nixpkgs.nixlore.dev>
References: <550663@nixpkgs.nixlore.dev> <550663.patch.5c66f12191cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550663#discussion_r3748996052
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moji/package.nix b/pkgs/by-name/mo/moji/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "moji";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-qt5eNxXm30QMmryolfRObogMQwtxXuI3ylIRy+YEaho=";
> +  };
> +
> +  vendorHash = "sha256-cCCwL7bqn+23YeLMiDEyCv+Gcu0xw068DgJDgaMb2tY=";
> +
> +  subPackages = [ "cmd/moji" ];

btw tests like [this one](https://github.com/Microck/moji/blob/main/internal/archivefont/archive_test.go) won't run due to this

in `preCheck` you can consider doing `unset subPackages` (should be a few examples in nixpkgs). If you need to skip tests there's also examples for building the `-skip` string.
Also you may need to add [`e2e`](https://github.com/Microck/moji/tree/main/e2e) to excludedPackages
