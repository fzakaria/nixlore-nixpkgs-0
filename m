From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buck2: Refactor to be dynamic, clean-up
Date: Thu, 28 Aug 2025 19:29:07 +0000
Message-ID: <437985.rc2308347918@nixpkgs.nixlore.dev>
In-Reply-To: <437985.patch.a9022a9cd608@nixpkgs.nixlore.dev>
References: <437985@nixpkgs.nixlore.dev> <437985.patch.a9022a9cd608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437985#discussion_r2308347918
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buck2/update.nu b/pkgs/by-name/bu/buck2/update.nu
> @@ -0,0 +1,49 @@
> [...]
> +      }
> +    }
> +  } | reduce { |val, accum| $accum | merge $val }
> +
> +  let new_manifest = $hashes
> +    | insert "version" $version
> +    | insert "preludeGit" $preludeHash
> +    | insert "preludeFod" $preludeHash

bug on this line
