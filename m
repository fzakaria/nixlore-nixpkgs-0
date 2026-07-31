From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Fri, 31 Jul 2026 21:38:31 +0000
Message-ID: <546306.rc3693513260@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.f4e22d09baba@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.f4e22d09baba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3693513260
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf-py/default.nix b/pkgs/development/python-modules/protobuf-py/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.1.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "protobuf_py";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-a9CKxNjxZhllu+JoVCnXkENwTN0e5yCnqJYXMxdCJAs=";
> +  };

For all packages, check if we cannot use `fetchFromGitHub` instead. If not, keep `fetchPypi` but leave a comment explaining why ("No tags on GitHub", "No GitHub repo", etc.)
