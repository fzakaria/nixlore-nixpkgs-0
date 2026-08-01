From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: 0.5.3 -> 0.6.1
Date: Sat, 01 Aug 2026 16:54:13 +0000
Message-ID: <543607.rc3696112489@nixpkgs.nixlore.dev>
In-Reply-To: <543607.rc3651132798@nixpkgs.nixlore.dev>
References: <543607@nixpkgs.nixlore.dev> <543607.rc3651132798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543607#discussion_r3696112489
X-GitHub-Login: aware70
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

I suppose you might also `set(SCWX_RELEASE_DATE <whatever>)` in upstream `CMakeLists.txt` or in a `release.cmake` file that could be passed to a `-C` flag (and that might be easier to update with a release script). That would allow upstream to tie that date to a commit/tag in the source.
