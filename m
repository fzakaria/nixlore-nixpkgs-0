From: "stacksparrow4" <stacksparrow4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Mon, 23 Mar 2026 20:09:45 +0000
Message-ID: <502043.rc2977325724@nixpkgs.nixlore.dev>
In-Reply-To: <502043.rc2973215106@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev> <502043.rc2973215106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#discussion_r2977325724
X-GitHub-Login: stacksparrow4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cprint/default.nix b/pkgs/development/python-modules/cprint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +buildPythonPackage {
> +  pname = "cprint";
> +  version = "1.2.2";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {

I see, in this case as it is a dependency of `jwt_tool` should I add it inline within `jwt_tool/package.nix` so that it isn't a package exposed by nixpkgs?

Alternatively, the README mentions "Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity". I don't think `cprint` is any of these (it seems to just be `print()` with colours), so perhaps this is alright?
