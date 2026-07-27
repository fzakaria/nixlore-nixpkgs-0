From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: rename to cursor
Date: Mon, 27 Jul 2026 04:49:43 +0000
Message-ID: <543625.rc3654469529@nixpkgs.nixlore.dev>
In-Reply-To: <543625.patch.6efb376069ce@nixpkgs.nixlore.dev>
References: <543625@nixpkgs.nixlore.dev> <543625.patch.6efb376069ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543625#discussion_r3654469529
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9645,8 +9645,14 @@ with pkgs;
> [...]
> +  cursor-fhs = cursor.fhs.overrideAttrs {
> +    strictDeps = true;
> +  };
> +  cursor-fhsWithPackages =
> +    f:
> +    (cursor.fhsWithPackages f).overrideAttrs {
> +      strictDeps = true;
> +    };

There should be a better way to achieve this, like enabling it in buildVscode builder
