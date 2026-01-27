From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: refactor top-level definitions
Date: Tue, 27 Jan 2026 17:54:31 +0000
Message-ID: <483987.rc2733190527@nixpkgs.nixlore.dev>
In-Reply-To: <483987.patch.f6b4eb5c5a75@nixpkgs.nixlore.dev>
References: <483987@nixpkgs.nixlore.dev> <483987.patch.f6b4eb5c5a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483987#discussion_r2733190527
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5373,45 +5381,27 @@ with pkgs;
> [...]
> -      withJitSealloc = false; # See https://bugs.php.net/bug.php?id=78927 and https://bugs.php.net/bug.php?id=78630
> -    };
> -  };
> -  php85Extensions = recurseIntoAttrs php85.extensions;
> -  php85Packages = recurseIntoAttrs php85.packages;
> +  # Import PHP interpreters
> +  phpInterpreters = callPackage ./../development/interpreters/php { };
> +  inherit (phpInterpreters)

```suggestion
  inherit (callPackage ./../development/interpreters/php { })
```

We don't need a top-level entry here, I don't think...
