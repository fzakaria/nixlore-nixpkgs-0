From: "dpaulat" <dpaulat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: 0.5.3 -> 0.6.1
Date: Sun, 26 Jul 2026 17:34:27 +0000
Message-ID: <543607.rc3653041958@nixpkgs.nixlore.dev>
In-Reply-To: <543607.rc3651132798@nixpkgs.nixlore.dev>
References: <543607@nixpkgs.nixlore.dev> <543607.rc3651132798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543607#discussion_r3653041958
X-GitHub-Login: dpaulat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supercell-wx/patches/skip-git-versioning.patch b/pkgs/by-name/su/supercell-wx/patches/skip-git-versioning.patch
> @@ -29,22 +29,23 @@ index c6c94020..000f6e6e 100644
> [...]
>  -        copyrightYear = datetime.datetime.fromtimestamp(repo.head.commit.committed_date).year
>  -    else:
>  -        commitString  = commitString + "+dirty"
>  -        copyrightYear = datetime.date.today().year
> --
> --    resourceDir = str(args.gitRepo_).replace("\\", "\\\\")
> --
> ++    releaseDate  = datetime.date.today().strftime("%Y-%m-%d")

This is now passed in as a parameter from CMake. package.nix defines SCWX_RELEASE_DATE, currently set to 2026-07-18 (v0.6.1 tag date). The python script will now use this variable. The patch file has been updated accordingly.

Assuming this is the desired change, I can add update the python script update upstream, and the patch can go away for v0.6.2, leaving only the SCWX_RELEASE_DATE in package.nix.
