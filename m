From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: speculatively try unpacking any file
Date: Mon, 12 Oct 2026 14:32:13 +0000
Message-ID: <566897.rc4249171851@nixpkgs.nixlore.dev>
In-Reply-To: <566897.rc4243724277@nixpkgs.nixlore.dev>
References: <566897@nixpkgs.nixlore.dev> <566897.rc4243724277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566897#discussion_r4249171851
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/setup-hook.sh b/pkgs/by-name/_7/_7zz/setup-hook.sh
> @@ -1,5 +1,17 @@
> [...]
> +    # recursively unpack. So it would just leave a .tar file in
> +    # the build directory
> +    return 1;
> +  fi
> +  # Disble stdout, progress, and error messages
> +  # yes to all
> +  # ignore NTFS streams
> +  # extract to symlinks rather than hardlinks

I got that from the 7zip help. My assumption for why it exists is since symlinks require admin on windows, they added a workaround that would extract symlinks as copies.
