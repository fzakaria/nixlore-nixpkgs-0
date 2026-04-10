From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Fri, 10 Apr 2026 12:29:46 +0000
Message-ID: <507836.rc3064232157@nixpkgs.nixlore.dev>
In-Reply-To: <507836.patch.0150e1894f23@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.patch.0150e1894f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3064232157
X-GitHub-Login: jopejoe1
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

Not every nix-store needs to be located at `/nix/store`, this code would probably not work as intended in cases where it's not.
