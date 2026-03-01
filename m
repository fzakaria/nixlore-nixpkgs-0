From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcp: init at 0.22.8
Date: Sun, 01 Mar 2026 13:24:42 +0000
Message-ID: <495264.rc2869038618@nixpkgs.nixlore.dev>
In-Reply-To: <495264.rc2867966586@nixpkgs.nixlore.dev>
References: <495264@nixpkgs.nixlore.dev> <495264.rc2867966586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495264#discussion_r2869038618
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcp/package.nix b/pkgs/by-name/dc/dcp/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  # Run code generation using the upstream Makefile.
> +  # Override SHELL for Nix sandbox compatibility.
> +  # Use full paths for PROTOC and CONTROLLER_GEN to avoid Makefile target conflicts.
> +  preBuild = ''
> +    make generate \
> +      SHELL="${bash}/bin/bash -o pipefail" \
> +      PROTOC="${protobuf}/bin/protoc" \

The Makefile either fails or tries to `curl` certain deps if these vars are not set like this.
