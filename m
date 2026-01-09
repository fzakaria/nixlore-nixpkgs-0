From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyzstd:_0.18.0_=E2=86=92_0.19.1?=
Date: Fri, 09 Jan 2026 13:01:05 +0000
Message-ID: <478390.rc2676119023@nixpkgs.nixlore.dev>
In-Reply-To: <478390.rc2676028105@nixpkgs.nixlore.dev>
References: <478390@nixpkgs.nixlore.dev> <478390.rc2676028105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478390#discussion_r2676119023
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -1,59 +1,41 @@
> [...]
> -    # pyzst needs a copy of upstream zstd's license
> -    ln -s ${zstd-c.src}/LICENSE zstd
> -  '';
> -
> -  nativeBuildInputs = [
> -    setuptools
> -  ];
> +  disabled = pythonOlder "3.10";

I found plenty of examples of such disabled attributes when grepping treewide, which is why I included it.

Is there any value in having this for out-of-tree python overrides (etc) that specify a specific version, or do other packages with things like `disabled = pythonOlder "3.9"` simply need cleaning up?
