From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluvio: init at 0.18.1
Date: Mon, 02 Mar 2026 12:49:24 +0000
Message-ID: <495549.rc2872264783@nixpkgs.nixlore.dev>
In-Reply-To: <495549.rc2869809228@nixpkgs.nixlore.dev>
References: <495549@nixpkgs.nixlore.dev> <495549.rc2869809228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495549#discussion_r2872264783
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluvio/package.nix b/pkgs/by-name/fl/fluvio/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # Mocks a small subsection of git some build.rs scripts need
> +    (writeShellScriptBin "git" ''
> +      if [[ "$1" == "rev-parse" && "$2" == "HEAD" ]]; then
> +        echo "${finalAttrs.src.rev}"
> +      else
> +        exit 1
> +      fi
> +    '')

The mock is a little bit fragile. If `build.rs` is ever modified to use other `git` commands, the package cannot  be updated automatically. Since `gitMinimal` is almost certainly going to be present in the nix store, it doesn't really cost anything to pull it in as an input.
