From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Mon, 03 Aug 2026 22:12:17 +0000
Message-ID: <548582.rc3708033971@nixpkgs.nixlore.dev>
In-Reply-To: <548582.patch.6cd6e1b1518d@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.patch.6cd6e1b1518d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3708033971
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
> @@ -27,4 +27,25 @@ applyPatches (final: {
> [...]
> +    # targets the old API.
> +    ''
> +      substituteInPlace src/s3select/include/encryption_internal_20.h \
> +        --replace-fail \
> +          '#include "arrow/util/span.h"' \
> +          '#include '
> +
> +      sed -i "1i #include <memory> include " src/s3select/include/internal_file_decryptor_20.h

TIL this works.
