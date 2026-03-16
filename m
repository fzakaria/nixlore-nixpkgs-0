From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Mon, 16 Mar 2026 04:40:57 +0000
Message-ID: <494568.rc2938109917@nixpkgs.nixlore.dev>
In-Reply-To: <494568.rc2936869428@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.rc2936869428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2938109917
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kv/kvrocks/package.nix b/pkgs/by-name/kv/kvrocks/package.nix
> @@ -0,0 +1,255 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "kvrocks";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-s4saKuezPYvcmKSqVBVDbPJcQXr6pVfIWjff7Txg8tY=";
> +  };
> +
> +  postPatch = ''

Since the upstream is hardcoded in cmake to download and compile source code, allowing the use of system libraries only via patches, I added a function to simplify the code here.
