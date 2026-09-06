From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-learn: backport fix for HTML repr performance
Date: Sun, 06 Sep 2026 16:20:33 +0000
Message-ID: <559933.rc3944547182@nixpkgs.nixlore.dev>
In-Reply-To: <559933.rc3943912539@nixpkgs.nixlore.dev>
References: <559933@nixpkgs.nixlore.dev> <559933.rc3943912539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559933#discussion_r3944547182
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
> @@ -40,7 +40,8 @@ buildPythonPackage (finalAttrs: {
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail " --template=maint_tools/templates/index.html" ""
> +      --replace-fail " --template=maint_tools/templates/index.html" "" \
> +      --replace-fail "scikit-learn>=1.5.0,!=1.7.0,!=1.9.0" "scikit-learn>=1.5.0,!=1.7.0"

I wasn't quite sure if `pythonRelaxDeps` would do the right thing in terms of only removing the `!=1.9.0` part of the version specification, but on second thought it does not really matter if `pythonRelaxDeps` removes all of the version specifiers as nixpkgs in essence overrides the determination of the entire dependency closure in any case.

Updated to use `pythonRelaxDeps` now.
