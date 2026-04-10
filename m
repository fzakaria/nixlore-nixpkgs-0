From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Fri, 10 Apr 2026 15:11:21 +0000
Message-ID: <507836.rc3065123316@nixpkgs.nixlore.dev>
In-Reply-To: <507836.rc3064232157@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.rc3064232157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3065123316
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh
> @@ -0,0 +1,51 @@
> [...]
> +# very hacky
> +extraRpath=""
> +prev=""
> +for param in "$@"; do
> +  case "$prev" in
> +    -L | -B)
> +      case "$param" in
> +        /nix/store/*)

Good point, fixed using `$NIX_STORE`. Unfortunately can't build `tests.stdenv` right now due to https://github.com/NixOS/nixpkgs/pull/507974#issuecomment-4216088314, but otherwise seems ok.
