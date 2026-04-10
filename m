From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Fri, 10 Apr 2026 15:58:02 +0000
Message-ID: <507836.rc3065363530@nixpkgs.nixlore.dev>
In-Reply-To: <507836.patch.0150e1894f23@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.patch.0150e1894f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3065363530
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh
> @@ -0,0 +1,57 @@
> [...]
> +# very hacky
> +extraRpath=""
> +prev=""
> +for param in "$@"; do
> +  case "$prev" in
> +    -L | -B)
> +      case "$param" in
> +        /nix/store/*)

Missed one here
