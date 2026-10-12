From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: speculatively try unpacking any file
Date: Mon, 12 Oct 2026 14:28:21 +0000
Message-ID: <566897.rc4249134517@nixpkgs.nixlore.dev>
In-Reply-To: <566897.rc4243694639@nixpkgs.nixlore.dev>
References: <566897@nixpkgs.nixlore.dev> <566897.rc4243694639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566897#discussion_r4249134517
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/setup-hook.sh b/pkgs/by-name/_7/_7zz/setup-hook.sh
> @@ -1,5 +1,17 @@
> [...]
> +    # the build directory
> +    return 1;
> +  fi
> +  # Disble stdout, progress, and error messages
> +  # yes to all
> +  # ignore NTFS streams
> +  # extract to symlinks rather than hardlinks
> +  7zz x -bso0 -bsp0 -bse0 -y -sns- -snld "$curSrc"

7zip is pretty chatty, and unpackers generally are silent. It should fail silently if for example it is added to the closure, but not for unpackPhase.
