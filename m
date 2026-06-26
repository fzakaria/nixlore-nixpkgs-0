From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptography: disable tests failing with overcommit
Date: Fri, 26 Jun 2026 21:03:35 +0000
Message-ID: <535423.rc3484122555@nixpkgs.nixlore.dev>
In-Reply-To: <535423.patch.6cddca7cc4ef@nixpkgs.nixlore.dev>
References: <535423@nixpkgs.nixlore.dev> <535423.patch.6cddca7cc4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535423#discussion_r3484122555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -36,6 +37,21 @@ buildPythonPackage rec {
> [...]
> +      name = "15097.patch";
> +      url = "https://github.com/pyca/cryptography/commit/2a3bb695e792ceeb2ee2b09706116343601d232a.patch";
> +      hash = "sha256-77WvEO/PzL+XrMyqns3nYBKs3j7iciewe7w4lY7DSiw=";
> +    })
> +    # Same PR, instead of always disabling this test - probe for enabled overcommit first
> +    (fetchpatch {
> +      name = "probe-overcommit.patch";
> +      url = "https://github.com/pyca/cryptography/commit/459c46badca39ce998fc00da80a848e070acf3c7.patch";

Please fetch the merged commits only and otherwise vendor the patch please
