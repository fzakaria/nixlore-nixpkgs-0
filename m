From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.shopify-spy: init at 0.4.1
Date: Thu, 12 Nov 2026 22:23:55 +0000
Message-ID: <581562.rc4557119889@nixpkgs.nixlore.dev>
In-Reply-To: <581562.patch.55e7eb4b7e09@nixpkgs.nixlore.dev>
References: <581562@nixpkgs.nixlore.dev> <581562.patch.55e7eb4b7e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581562#discussion_r4557119889
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shopify-spy/default.nix b/pkgs/development/python-modules/shopify-spy/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    respx
> +  ]
> +  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
> +
> +  # The CLI writes its log under the platformdirs state directory
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

Nitpick: writableTmpDirAsHomeHook exists
