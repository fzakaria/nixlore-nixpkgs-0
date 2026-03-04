From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.5.3
Date: Wed, 04 Mar 2026 15:01:41 +0000
Message-ID: <474002.rc2884296226@nixpkgs.nixlore.dev>
In-Reply-To: <474002.rc2873878857@nixpkgs.nixlore.dev>
References: <474002@nixpkgs.nixlore.dev> <474002.rc2873878857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474002#discussion_r2884296226
X-GitHub-Login: dtomvan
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

I think we should keep our jdk version in sync with upstream's, but I don't think there's currently any version in nixpkgs like `>=22.0.0 <25.0.0` so this is probably the way to go for now.

Edit: you could unhardcode it with `${lib.versions.major jdk.version}`
