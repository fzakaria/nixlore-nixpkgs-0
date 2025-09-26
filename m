From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Fri, 26 Sep 2025 09:53:01 +0000
Message-ID: <445935.rc2381724211@nixpkgs.nixlore.dev>
In-Reply-To: <445935.rc2381591444@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev> <445935.rc2381591444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#discussion_r2381724211
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "GDQuest";
> +    repo = "GDScript-formatter";
> +    tag = version;
> +    hash = "sha256-2xbsQUt5jfWEvhOix+WEK9rP7tb2DZ0BX35YqPpdyuc=";
> +  };
> +
> +  cargoHash = "sha256-RqNgPEP/phhobwAl8a3sm5iaiwdTpwdJ8NtnzJPd6uQ=";

Asked on the Rust channel on Matrix and got a response from @dramforever for why this is happening:

> gdscript-formatter depends on a fork of tree-sitter-gdscript, which has both the `bindings/swift/TreeSitterGdscript` directory and `bindings/swift/TreeSitterGDscript` directory
>
> https://github.com/NathanLovato/tree-sitter-gdscript/tree/gdquest/GDScript-formatter/bindings/swift
>
> since macos is case insensitive, this is not possible and the files involved forced to overwrite each other

We could ask upstream to fix this, but I'm also wondering if there is any way to workaround the issue.
