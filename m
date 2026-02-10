From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyiceberg: 0.10.0 -> 0.11.0
Date: Tue, 10 Feb 2026 23:58:33 +0000
Message-ID: <489002.rc2790835969@nixpkgs.nixlore.dev>
In-Reply-To: <489002.patch.c4ce4e2a1b60@nixpkgs.nixlore.dev>
References: <489002@nixpkgs.nixlore.dev> <489002.patch.c4ce4e2a1b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489002#discussion_r2790835969
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
> @@ -237,6 +223,18 @@ buildPythonPackage rec {
> [...]
> +    # AssertionError: assert 'grant_type=c...scope=catalog' == 'grant_type=c...scope=catalog'
> +    "test_auth_header"
> +
> +    # AttributeError: module 'azure' has no attribute 'identity'
> +    "test_entra_auth_manager_default_credential"
> +    "test_entra_auth_manager_custom_scopes"
> +    "test_entra_auth_manager_token_failure"
> +    "test_entra_auth_manager_with_managed_identity_client_id"

These should be fixed by adding azure-identity? Try adding optional-deps.entra-auth to nativeCheckInputs.
