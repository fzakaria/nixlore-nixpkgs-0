From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buck2: Refactor to be dynamic, clean-up
Date: Sun, 31 Aug 2025 20:43:34 +0000
Message-ID: <437985.rc2312620856@nixpkgs.nixlore.dev>
In-Reply-To: <437985.rc2308347918@nixpkgs.nixlore.dev>
References: <437985@nixpkgs.nixlore.dev> <437985.rc2308347918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437985#discussion_r2312620856
X-GitHub-Login: RossSmyth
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

Good catch!
