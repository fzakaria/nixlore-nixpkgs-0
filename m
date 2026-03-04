From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.5.3
Date: Wed, 04 Mar 2026 15:13:22 +0000
Message-ID: <474002.rc2884361166@nixpkgs.nixlore.dev>
In-Reply-To: <474002.rc2873878857@nixpkgs.nixlore.dev>
References: <474002@nixpkgs.nixlore.dev> <474002.rc2873878857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474002#discussion_r2884361166
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    repo = "tree-sitter-pkl";
> +    rev = "v0.20.0";
> +    hash = "sha256-HfZ2NwO466Le2XFP1LZ2fLJgCq4Zq6hVpjChzsIoQgA=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace buildSrc/src/main/kotlin/BuildInfo.kt \
> +      --replace-fail 'val jdkVersion: Int = 22' 'val jdkVersion: Int = 25' \

ah okay, that makes sense
on a related note, it's kinda odd that the pkl package uses temurin-bin-21 though
