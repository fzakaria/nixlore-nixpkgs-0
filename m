From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.intel-extension-for-pytorch: init at 2.7.0
Date: Thu, 31 Jul 2025 19:10:27 +0000
Message-ID: <429869.rc2246183855@nixpkgs.nixlore.dev>
In-Reply-To: <429869.rc2245904134@nixpkgs.nixlore.dev>
References: <429869@nixpkgs.nixlore.dev> <429869.rc2245904134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429869#discussion_r2246183855
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix b/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "intel-extension-for-pytorch";
> +    tag = "v${version}+cpu";
> +    fetchSubmodules = true;
> +    # leaveDotGit = true;
> +    deepClone = true;

Currently, `setup.py` fails as it tries to run `git submodule status` on the submodules. But `fetchFromGitHub` does not leave the submodules' `.git` directories.
This was only an attempt, but it does not work. I think that we'll need to patch this behavior.
