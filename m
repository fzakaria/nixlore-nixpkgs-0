From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mwclient: 0.11.0 -> 0.11.0-unstable-2026-04-08 (and adopt)
Date: Wed, 29 Jul 2026 13:27:19 +0000
Message-ID: <542741.rc3674684601@nixpkgs.nixlore.dev>
In-Reply-To: <542741.patch.aa82506a572f@nixpkgs.nixlore.dev>
References: <542741@nixpkgs.nixlore.dev> <542741.patch.aa82506a572f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542741#discussion_r3674684601
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwclient/default.nix b/pkgs/development/python-modules/mwclient/default.nix
> @@ -9,24 +9,26 @@
> [...]
> +    sha256 = "sha256-R2erz4oo6111haxlc9zhpgWhihFjMT2Mg/kdWERzcp4=";
>    };
>  
>    propagatedBuildInputs = [
>      requests
>      requests-oauthlib
>      six
> +    hatchling

This is probably better to use as this instead of adding hatchling to `propagatedBuildInputs`:
```nix
build-system = [ hatchling ];
```
