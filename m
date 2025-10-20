From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 21:02:40 +0000
Message-ID: <453976.rc2446119170@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.e9d565b25c8f@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.e9d565b25c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446119170
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lb-matching-tools/default.nix b/pkgs/development/python-modules/lb-matching-tools/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  dependencies = [ regex ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "lb_matching_tools" ];
> +
> +  passthru.updateScript = nix-update-script { };

By default, [python libraries already have an update script](https://github.com/NixOS/nixpkgs/blob/7d19100fc0608a3a2e0109ebd36a75328eaef20e/pkgs/development/interpreters/python/mk-python-derivation.nix#L423), so this is actually not required.

Same suggestion for other derivations that don't need to be updated from branch.
