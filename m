From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Wed, 07 Jan 2026 08:12:08 +0000
Message-ID: <471304.rc2667459827@nixpkgs.nixlore.dev>
In-Reply-To: <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2667459827
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +      mainProgram = "pac";
> +      platforms = lib.platforms.all;
> +    };
> +  };
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "gephgui-wry";
> +  inherit version src;

This makes it hard to override `src` or `version`.  Instead, define both here and use `finalAttrs.src` in everywhere else.
