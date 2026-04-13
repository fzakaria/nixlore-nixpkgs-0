From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: Fix usage
Date: Mon, 13 Apr 2026 11:53:38 +0000
Message-ID: <509509.rc3072787334@nixpkgs.nixlore.dev>
In-Reply-To: <509509.patch.e2b7c5448a74@nixpkgs.nixlore.dev>
References: <509509@nixpkgs.nixlore.dev> <509509.patch.e2b7c5448a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509509#discussion_r3072787334
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
> @@ -36,6 +40,7 @@ buildPythonApplication rec {
>      pyserial
>      setuptools
>      wxpython
> +    pynmeagps

- `pyproject = true;` would have caught the missing dependency at build time. Mind replacing `format = "setuptools";` with that and switching from `propagatedBuildInputs` to `dependencies`?
- Nit, non-blocking: The dependency list here looks sorted. Consider keeping it sorted.
