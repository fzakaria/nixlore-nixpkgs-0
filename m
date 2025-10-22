From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Wed, 22 Oct 2025 23:31:08 +0000
Message-ID: <449340.rc2453576216@nixpkgs.nixlore.dev>
In-Reply-To: <449340.rc2453354644@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev> <449340.rc2453354644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#discussion_r2453576216
X-GitHub-Login: RossComputerGuy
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

Hmm, might be better to add a way to skip outputs and have it default to skipping `dev`.
