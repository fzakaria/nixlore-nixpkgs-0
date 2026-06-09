From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcengine: 0.50.0rc2 -> 0.50.0
Date: Tue, 09 Jun 2026 12:27:24 +0000
Message-ID: <529911.rc3380553335@nixpkgs.nixlore.dev>
In-Reply-To: <529911.patch.73413d12d062@nixpkgs.nixlore.dev>
References: <529911@nixpkgs.nixlore.dev> <529911.patch.73413d12d062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529911#discussion_r3380553335
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcengine/default.nix b/pkgs/development/python-modules/qcengine/default.nix
> @@ -36,28 +30,16 @@ buildPythonPackage rec {
> [...]
> -    viz = [
> -      ipykernel
> -      nglview
> -    ];
> -  };
> -
> -  nativeCheckInputs = [ pytestCheckHook ] ++ lib.concatAttrValues optional-dependencies;
> +  nativeCheckInputs = [ pytestCheckHook ];

The package previously exposed `optional-dependencies` (extras like `align`/`viz`) and also used them for check inputs. Removing `optional-dependencies` is a behavioral/API change for Nix consumers who relied on those extras being available via the derivation metadata. Consider reintroducing `optional-dependencies` to preserve extras exposure; if the goal is to reduce test-time dependencies, you can keep `nativeCheckInputs` minimal while still retaining the extras definitions.
