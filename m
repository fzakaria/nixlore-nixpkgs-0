From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apachetomcatscanner: Remove urllib3 DEFAULT_CIPHERS to support urllib3 2.x & Fix mainProgram executable
Date: Mon, 26 Jan 2026 14:06:22 +0000
Message-ID: <483857.rc2727745145@nixpkgs.nixlore.dev>
In-Reply-To: <483857.patch.e5e48e4e2671@nixpkgs.nixlore.dev>
References: <483857@nixpkgs.nixlore.dev> <483857.patch.e5e48e4e2671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483857#discussion_r2727745145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apachetomcatscanner/package.nix b/pkgs/by-name/ap/apachetomcatscanner/package.nix
> @@ -16,10 +16,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +
> +    for f in apachetomcatscanner/utils/network.py apachetomcatscanner/utils/scan.py; do
> +      if [ -f "$f" ] && grep -Fq 'requests.packages.urllib3.util.ssl_.DEFAULT_CIPHERS' "$f"; then
> +        substituteInPlace "$f" \
> +          --replace-fail 'requests.packages.urllib3.util.ssl_.DEFAULT_CIPHERS += ":HIGH:!DH:!aNULL"' \
> +          "$replacement"
> +      fi
> +    done

I have the feeling we should use a patch here for simplicity.
