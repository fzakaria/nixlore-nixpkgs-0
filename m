From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stestrCheckHook: init
Date: Thu, 19 Feb 2026 22:14:51 +0000
Message-ID: <489221.rc2830415966@nixpkgs.nixlore.dev>
In-Reply-To: <489221.patch.38af642d2f60@nixpkgs.nixlore.dev>
References: <489221@nixpkgs.nixlore.dev> <489221.patch.38af642d2f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489221#discussion_r2830415966
X-GitHub-Login: SuperSandro2000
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

Do we accidentally disable tests here that partially match? Do we need to add ^$?
