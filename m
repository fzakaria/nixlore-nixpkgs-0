From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Wed, 05 Aug 2026 21:41:04 +0000
Message-ID: <506686.rc3724266318@nixpkgs.nixlore.dev>
In-Reply-To: <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev> <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#discussion_r3724266318
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-client/package.nix b/pkgs/by-name/ac/actual-client/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +    # bash
> +    ''
> +      # upstream had an issue, where binaries for x86 Mac had included blobs for
> +      # aarch (cross-compiling issue?) so they decided to recompile some
> +      # packages after `yarn install` for the right architecture. however, this
> +      # breaks build on Nix, and I doubt someone would cross-compile this
> +      # package using Nix
> +      cat <<< $(${lib.getExe jq} 'del(.build.beforePack)' packages/desktop-electron/package.json) > packages/desktop-electron/package.json

I would probably also delete the electron fuses, since we will be using the nixpkgs packaged electron where fuses cannot be changed. So probably use `del(.build.beforePack, .build.electronFuses)`
