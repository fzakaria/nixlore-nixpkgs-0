From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] darwin.sourceRelease: 14.4/15.4/15.6 -> 26.3
Date: Sun, 26 Apr 2026 01:03:36 +0000
Message-ID: <511211.rc3142807415@nixpkgs.nixlore.dev>
In-Reply-To: <511211.patch.380938484b4b@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev> <511211.patch.380938484b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211#discussion_r3142807415
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
> @@ -27,13 +28,13 @@ let
> [...]
>          '${xnu}/libkern/firehose/firehose_types_private.h' \
>          '${xnu}/libkern/firehose/tracepoint_private.h'
>  
> -      for dir in arm i386 machine; do
> +      for dir in arm i386 kern machine; do
>          mkdir -p "$out/include/$dir"
>          for file in '${xnu}/osfmk/'$dir/*; do
>            name=$(basename "$file")

We can’t use `xnuHeaders` for these, I guess?
