From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb-odbc: init at 1.5.5.0
Date: Mon, 31 Aug 2026 16:18:39 +0000
Message-ID: <552148.rc3896287759@nixpkgs.nixlore.dev>
In-Reply-To: <552148.patch.4efc182c096d@nixpkgs.nixlore.dev>
References: <552148@nixpkgs.nixlore.dev> <552148.patch.4efc182c096d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552148#discussion_r3896287759
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb-odbc/package.nix b/pkgs/by-name/du/duckdb-odbc/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    hash = "sha256-uh4Jle/gbHyd4rUfoyW0u35fx9dcvEEzTg8QnuHdiwY=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ unixodbc ];
> +
> +  strictDeps = true;

nit: this order is very weird


```suggestion
  pname = "duckdb-odbc";
  version = "1.5.5.0";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "duckdb";
    repo = "duckdb-odbc";
    tag = "v${finalAttrs.version}";
    hash = "sha256-uh4Jle/gbHyd4rUfoyW0u35fx9dcvEEzTg8QnuHdiwY=";
  };

  nativeBuildInputs = [
    cmake
  ];
  
  buildInputs = [
    unixodbc
  ];
```
