From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: document version testing of the current package with finalAttrs
Date: Thu, 10 Sep 2026 13:25:48 +0000
Message-ID: <530971.rc3979531229@nixpkgs.nixlore.dev>
In-Reply-To: <530971.patch.9d79b595d796@nixpkgs.nixlore.dev>
References: <530971@nixpkgs.nixlore.dev> <530971.patch.9d79b595d796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530971#discussion_r3979531229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -308,6 +308,26 @@ A common usage of the `version` attribute is to specify `version = "v${version}"
> [...]
> +```nix
> +{
> +  stdenv,
> +  # ...
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  #...
> +  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };

Are we not supposed to use the hook for version checking?
