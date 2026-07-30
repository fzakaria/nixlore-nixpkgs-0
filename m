From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywidevine: init at 1.9.0
Date: Thu, 30 Jul 2026 14:39:47 +0000
Message-ID: <547411.rc3683621532@nixpkgs.nixlore.dev>
In-Reply-To: <547411.r4819956029@nixpkgs.nixlore.dev>
References: <547411@nixpkgs.nixlore.dev> <547411.r4819956029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547411#discussion_r3683621532
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [ construct ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pymp4" ];

`pymp4` ships a `tests/` suite (unittest-based) but checks are disabled. Enabling these tests should be straightforward and helps catch regressions, especially since this package is a parser library.
