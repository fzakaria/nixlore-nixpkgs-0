From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluvio: init at 0.18.1
Date: Sun, 01 Mar 2026 21:10:41 +0000
Message-ID: <495549.rc2869809228@nixpkgs.nixlore.dev>
In-Reply-To: <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
References: <495549@nixpkgs.nixlore.dev> <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495549#discussion_r2869809228
X-GitHub-Login: Sigmanificient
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

I believe the goal is to avoid using `git` here, what about using `gitMinimal`?
