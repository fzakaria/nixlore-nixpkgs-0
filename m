From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: speculatively try unpacking any file
Date: Tue, 13 Oct 2026 01:46:26 +0000
Message-ID: <566897.rc4253921289@nixpkgs.nixlore.dev>
In-Reply-To: <566897.rc4243724277@nixpkgs.nixlore.dev>
References: <566897@nixpkgs.nixlore.dev> <566897.rc4243724277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566897#discussion_r4253921289
X-GitHub-Login: booxter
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

I suspect there's some confusion. Maybe you misread the help message, since what you describe fits the description of this option:
```
-snl : store symbolic links as links
```
In contrast, `-snld` is not described in the help message at all.

As I understand, `d` [means](https://github.com/ip7z/7zip/blob/9128b80e3a471108678e2b3ec3c985861c8d7b0f/CPP/7zip/UI/Common/ArchiveCommandLine.cpp#L1628-L1636) "(allow) d(angerous) links". And there are multiple levels of "dangerous-ness" that you can specify with `-snld<value>`. The default value with `-snld` is 9. Which then [disables](https://github.com/ip7z/7zip/blob/9128b80e3a471108678e2b3ec3c985861c8d7b0f/CPP/7zip/UI/Common/ArchiveExtractCallback.cpp#L2327-L2328) some checks for symlinks with `..` component.
