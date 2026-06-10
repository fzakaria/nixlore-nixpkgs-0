From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysail: init at 0.6.4
Date: Wed, 10 Jun 2026 16:41:26 +0000
Message-ID: <530421.rc3389961108@nixpkgs.nixlore.dev>
In-Reply-To: <530421.patch.e701169bd8a5@nixpkgs.nixlore.dev>
References: <530421@nixpkgs.nixlore.dev> <530421.patch.e701169bd8a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530421#discussion_r3389961108
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysail/default.nix b/pkgs/development/python-modules/pysail/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  doCheck = false;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = pysail;
> +    };
> +  };

Using `package = pysail;` inside the `pysail` derivation can trigger self-referential evaluation/infinite recursion in Nixpkgs patterns. Prefer referencing the package being built via `finalAttrs.finalPackage` (or equivalent) to avoid depending on the enclosing attribute name.
