From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Tue, 07 Oct 2025 17:03:33 +0000
Message-ID: <449340.rc2411296805@nixpkgs.nixlore.dev>
In-Reply-To: <449340.rc2411133311@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev> <449340.rc2411133311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#discussion_r2411296805
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh b/pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh
> @@ -0,0 +1,19 @@
> [...]
> +
> +pythonShebangsFixupPhase() {
> +    echo "Executing pythonShebangsFixupHook"
> +
> +    # TODO: consider other outputs than $out
> +    for path in $(@gnugrep@/bin/grep -l -r '#!@pythonOnBuildForHost@' "$out"); do
> +      sed -i 's|@pythonOnBuildForHost@|@python@|g' "$path"
> +    done

Done
