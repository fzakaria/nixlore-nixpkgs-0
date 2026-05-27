From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: Broken authentication since 3.5.xx
Date: Wed, 27 May 2026 11:25:58 +0000
Message-ID: <524797.c4554088850@nixpkgs.nixlore.dev>
In-Reply-To: <524797@nixpkgs.nixlore.dev>
References: <524797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524797#issuecomment-4554088850
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a side product of this package moving to a from-source build. I have only tested loading a repo and commiting and switching branches and such, which all still work. But it seems like all scripts that git has under `libexec/git-core` aren't loaded properly by the dugite wrapper. That means all of the following commands probably don't work:
```ShellSession
$ ls -l $(nix build --print-out-paths nixpkgs#git)/libexec/git-core | grep -vE '( -> )?git$' | awk '{ print $7 }'
git-archimport
git-citool
git-credential-netrc
git-cvsexportcommit
git-cvsimport
git-cvsserver
git-daemon
git-difftool--helper
git-filter-branch
git-gui--askpass
git-gui--askyesno
git-http-backend
git-http-fetch
git-http-push
git-imap-send
git-instaweb
git-merge-octopus
git-merge-one-file
git-merge-resolve
git-mergetool
git-mergetool--lib
git-p4
git-quiltimport
git-remote-ftp
git-remote-ftps
git-remote-http
git-remote-https
git-request-pull
git-send-email
git-sh-i18n
git-sh-i18n--envsubst
git-sh-setup
git-shell
git-submodule
git-subtree
git-web--browse
mergetools
scalar
```
Sorry for that. Investigating a fix.
