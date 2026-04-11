From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-mla: init at 1.0.0-unstable-2026-03-31
Date: Sat, 11 Apr 2026 07:19:16 +0000
Message-ID: <508643.rc3067733601@nixpkgs.nixlore.dev>
In-Reply-To: <508643.patch.37750273c120@nixpkgs.nixlore.dev>
References: <508643@nixpkgs.nixlore.dev> <508643.patch.37750273c120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508643#discussion_r3067733601
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-mla/default.nix b/pkgs/development/python-modules/flash-mla/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail \
> +        'subprocess.run(["git", "submodule", "update", "--init", "csrc/cutlass"])' \
> +        ""
> +  '';
> +
> +  env = optionalAttrs cudaSupport {

This gives me heartburn every time I see it. Some day we’ll fix their packaging. Some day…
