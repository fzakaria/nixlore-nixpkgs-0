From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Tue, 02 Jun 2026 15:06:55 +0000
Message-ID: <519077.c4603773744@nixpkgs.nixlore.dev>
In-Reply-To: <519077@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#issuecomment-4603773744
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is some discussion about preventing the ut1999 package to redownload the ISO-files on [discourse](https://discourse.nixos.org/t/preventing-ut1999-iso-redownloads/77870). Consider providing the `iso` derivation via `passthru` and/or splitting up a `ut2004-data` package to keep the needed rebuilds minimal.

I went with the following package set:

- ut2004Packages.image: disc image.
- ut2004Packages.data: extraction of cab files from the disc image.
- ut2004Packages.game: game patched, original files symlink to ut2004-data files.

The default package installs ut2004Packages.game.

Now one has the possibility to pin ut2004Packages.image and any change to libarchive won't trigger a re-download. Of course it means they'll consume extra disk space.  
You can pin ut2004Packages.data instead, but any change to libarchive will trigger a re-download.  
Now you have the choice, personally I perfer pinning ut2004Packages.image to speed up my OS updates.
