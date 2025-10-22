From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Wed, 22 Oct 2025 21:06:32 +0000
Message-ID: <449340.rc2453354644@nixpkgs.nixlore.dev>
In-Reply-To: <449340.patch.4a84527eb681@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev> <449340.patch.4a84527eb681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#discussion_r2453354644
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh b/pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh
> @@ -0,0 +1,26 @@
> [...]
> +      sed -i 's|@pythonOnBuildForHost@|@python@|g' "$path"
> +    done
> +}
> +
> +pythonShebangsFixupPhase() {
> +    echo "Executing pythonShebangsFixupHook"
> +
> +    for output in $(getAllOutputNames); do pythonFixShebangs "$output" done

that sounds incorrect for python scripts in dev outputs, for example.
