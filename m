From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymp4: init at 1.4.0
Date: Thu, 30 Jul 2026 14:34:08 +0000
Message-ID: <547409.rc3683576089@nixpkgs.nixlore.dev>
In-Reply-To: <547409.patch.910947799a4d@nixpkgs.nixlore.dev>
References: <547409@nixpkgs.nixlore.dev> <547409.patch.910947799a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547409#discussion_r3683576089
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonRelaxDeps = [ "construct" ];
> +
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [ construct ];
> +
> +  doCheck = false;

`doCheck = false;` is set without an explanation. In this tree it’s common to leave a brief comment for why tests are disabled (e.g. `pkgs/development/python-modules/pyfastnoiselite/default.nix:26-27`, `sphinxext-rediraffe/default.nix:27-29`). Please add a short rationale (no tests / failing / missing deps) so future maintainers know whether it can be re-enabled.
