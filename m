From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptography: disable tests failing with overcommit
Date: Sat, 27 Jun 2026 17:49:33 +0000
Message-ID: <535423.rc3486494551@nixpkgs.nixlore.dev>
In-Reply-To: <535423.rc3484122555@nixpkgs.nixlore.dev>
References: <535423@nixpkgs.nixlore.dev> <535423.rc3484122555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535423#discussion_r3486494551
X-GitHub-Login: CertainLach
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

I see, it was squashed upstream, replaced patches with their squashed commit
