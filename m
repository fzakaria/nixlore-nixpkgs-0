From: "dpaulat" <dpaulat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: 0.5.3 -> 0.6.1
Date: Sun, 26 Jul 2026 00:30:42 +0000
Message-ID: <543607.rc3651356972@nixpkgs.nixlore.dev>
In-Reply-To: <543607.rc3651132798@nixpkgs.nixlore.dev>
References: <543607@nixpkgs.nixlore.dev> <543607.rc3651132798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543607#discussion_r3651356972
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

The date you are seeing in the About dialog comes from the `copyrightYear_` variable. The releaseDate_ is a new date string that goes into the Flatpak manifest, and is not visible in the UI (net.supercellwx.app.metainfo.xml.in).

I don't think the NixOS build should necessarily care about this, but if something else reuses this value in the future, it could become problematic. Did you have a suggestion on a better way to derive this?
