From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stestrCheckHook: init
Date: Fri, 20 Feb 2026 17:35:27 +0000
Message-ID: <489221.rc2834337673@nixpkgs.nixlore.dev>
In-Reply-To: <489221.rc2830415966@nixpkgs.nixlore.dev>
References: <489221@nixpkgs.nixlore.dev> <489221.rc2830415966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489221#discussion_r2834337673
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
> @@ -0,0 +1,27 @@
> [...]
> +    echo "Executing stestrCheckPhase"
> +    runHook preCheck
> +
> +    # Compose arguments
> +    local -a flagsArray=()
> +
> +    if [[ -n "${disabledTests[*]-}" ]]; then
> +        flagsArray+=(--exclude-regex "($(concatStringsSep "|" disabledTests))")

Both options are possible.
We can assume the given arguments are of regex type, leaving it to the user to add appropriate guards.
Alternatively, we could allow disabling only discrete tests.
A third option: introduce a non-"standard" options, such as `disableTestRegex` but it might create confusion
