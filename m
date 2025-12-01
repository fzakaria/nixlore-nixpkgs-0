From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresqlPackages.postgis: cannot upgrade from older versions
Date: Mon, 01 Dec 2025 08:47:47 +0000
Message-ID: <466292.c3595318826@nixpkgs.nixlore.dev>
In-Reply-To: <466292@nixpkgs.nixlore.dev>
References: <466292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466292#issuecomment-3595318826
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say that someone with a deep understanding of postgis should look at whether those upgrade scripts are likely to be reliable for years in the future and if they are, to remove the disabling.

Yes they are. This is the standard upgrade mechanism for postgresql extension.

Anyway, the postgis installation is done is such a way that most of those files are just symlinks to a (nearly) empty template file. 

Actually, before the [refactoring of upgrade scripts](https://trac.osgeo.org/postgis/ticket/5092) (which decreases the number of upgrade scripts by using ANY placeholder, if I understand correctly), there was no such option. Now with this option, you can disable this automatic generation of upgrade script for all upgrade paths, but if you do, [you're supposed to use an extra make target to generate one for your use case](https://trac.osgeo.org/postgis/changeset/dfb471df8db21fd115a38bedabd2911f4dc4e324/git). Apparently, the fact there was a lot of sql upgrade files was a pain point for some packaging system which needs a static list of installed files (?). Overall, I don't think it applies to us, and it does not decrease the size of `share/postgresql/extension`, due to the symbolik links.

So I don't see which value *not* shipping those brings. I actually see only drawbacks and the needs for more manual action for system administrators.
