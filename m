From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Sun, 09 Aug 2026 19:43:48 +0000
Message-ID: <548582.rc3745009307@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3744976892@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3744976892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3745009307
X-GitHub-Login: nh2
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
> +      sed -i '1i #include ' src/s3select/include/internal_file_decryptor_20.h

I first thought to comment whether we should have a `grep` that checks it's not already present, but then didn't since the other changes that go along with it have `--replace-fail` and will fail loudly once ceph updates, this seems OK.
