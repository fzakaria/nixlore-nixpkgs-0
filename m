From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.pylance: 8.0.0 -> 9.0.0
Date: Mon, 03 Aug 2026 21:58:33 +0000
Message-ID: <547095.rc3707965884@nixpkgs.nixlore.dev>
In-Reply-To: <547095.rc3707938530@nixpkgs.nixlore.dev>
References: <547095@nixpkgs.nixlore.dev> <547095.rc3707938530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547095#discussion_r3707965884
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai-cli/default.nix b/pkgs/development/python-modules/crewai-cli/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    "test_publish_failure"
> +
> +    # AssertionError: assert '"crewai[tools]>=1.15.0,<2.0.0"' in content
> +    "test_create_success"
> +  ];
> +
> +  # Circular dependency with crewai
> +  passthru.tests = finalAttrs.finalPackage.overrideAttrs (old: {

Yes, but here we do want install checks to run on the base derivation as it has `versionCheckHook`. Only `pytestCheckHook` should be limited to the override.
