From: "nagapraneethk" <nagapraneethk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 19:32:36 +0000
Message-ID: <452990.rc2441036191@nixpkgs.nixlore.dev>
In-Reply-To: <452990.rc2440862458@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev> <452990.rc2440862458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#discussion_r2441036191
X-GitHub-Login: nagapraneethk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conkeyscan/package.nix b/pkgs/by-name/co/conkeyscan/package.nix
> @@ -27,6 +27,8 @@ python.pkgs.buildPythonApplication rec {
>    version = "1.1.0";
>    pyproject = true;
>  
> +  dontCheckRuntimeDeps = true;

@dotlambda I've replaced `dontCheckRuntimeDeps` with `fetchpatch` as requested.

**Changes:**
- Removed `dontCheckRuntimeDeps = true`  
- Added `fetchpatch` to pull changes from my upstream PR: CompassSecurity/conkeyscan#3
- Updated `dependencies` to use `fake-useragent`
- Tested: ✅ builds successfully on aarch64-darwin, patch applies cleanly

The patch pulls from my fork until CompassSecurity/conkeyscan#3 is merged and released. Once that happens, this patch can be removed and the version bumped.

Ready for re-review!
