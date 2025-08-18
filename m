From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Mon, 18 Aug 2025 14:43:17 +0000
Message-ID: <433057.rc2282622146@nixpkgs.nixlore.dev>
In-Reply-To: <433057.rc2281065540@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev> <433057.rc2281065540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#discussion_r2282622146
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/minfeatures.nix b/lib/minfeatures.nix
> @@ -0,0 +1,16 @@
> [...]
> +      condition = builtins ? nixVersion && builtins.compareVersions "2.18" builtins.nixVersion != 1;
> +    }
> +  ];
> +in
> +# Exposes the missing features for evaluating Nixpkgs
> +builtins.map ({ description, ... }: description) (
> +  builtins.filter ({ condition, ... }: !condition) features
> +)

Did that, returning `{ all, supported, missing }`.
