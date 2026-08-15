From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Sat, 15 Aug 2026 10:31:03 +0000
Message-ID: <511735.rc3789189341@nixpkgs.nixlore.dev>
In-Reply-To: <511735.rc3157760249@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev> <511735.rc3157760249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#discussion_r3789189341
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/update/update.sh b/pkgs/by-name/go/goose-cli/update/update.sh
> @@ -0,0 +1,322 @@
> [...]
> +
> +text = pathlib.Path(sys.argv[1]).read_text()
> +match = re.search(r'(?m)^  version = "([^"]+)";$', text)
> +if not match:
> +    raise SystemExit("unable to find version")
> +print(match.group(1))
> +PY
> +}

The mixed shell/Python updater has been removed entirely in favor of `nix-update-script`.
