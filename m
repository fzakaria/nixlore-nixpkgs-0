From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: speculatively try unpacking any file
Date: Sun, 11 Oct 2026 23:26:31 +0000
Message-ID: <566897.rc4243689161@nixpkgs.nixlore.dev>
In-Reply-To: <566897.patch.c9eec49812c9@nixpkgs.nixlore.dev>
References: <566897@nixpkgs.nixlore.dev> <566897.patch.c9eec49812c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566897#discussion_r4243689161
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/setup-hook.sh b/pkgs/by-name/_7/_7zz/setup-hook.sh
> @@ -1,5 +1,17 @@
> [...]
> +    # Compressed tarballs should use tar instead, and 7zip doesn't
> +    # recursively unpack. So it would just leave a .tar file in
> +    # the build directory
> +    return 1;
> +  fi
> +  # Disble stdout, progress, and error messages
> +  # yes to all
> +  # ignore NTFS streams

If you mean `-sns`, it's not just about NTFS streams. It's also about APFS "streams" (which is why it was added in the first place)
