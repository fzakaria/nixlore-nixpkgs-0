From: "aporro1" <aporro1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluvio: init at 0.18.1
Date: Mon, 02 Mar 2026 14:46:43 +0000
Message-ID: <495549.rc2872853001@nixpkgs.nixlore.dev>
In-Reply-To: <495549.rc2869809228@nixpkgs.nixlore.dev>
References: <495549@nixpkgs.nixlore.dev> <495549.rc2869809228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495549#discussion_r2872853001
X-GitHub-Login: aporro1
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

Updated to gitMinimal. I dont think this choice deserved so much discussion, if the build scripts or anything else started doing more with git during a version bump builds would fail and the maintainer that did it can make the 5 second pivot to using gitMinimal, this under no circumstances ever results in a broken package in the repo but i dont want this to be a blocker.
