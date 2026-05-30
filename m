From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fuse-python depends on fuse2
Date: Sat, 30 May 2026 07:49:48 +0000
Message-ID: <522986.c4582154385@nixpkgs.nixlore.dev>
In-Reply-To: <522986@nixpkgs.nixlore.dev>
References: <522986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522986#issuecomment-4582154385
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's used directly only by acme-tiny and bup. These are all the affected packages (computed with nixpkgs-review):

- bup
- datalad
- datalad-gooey-unstable
- git-annex
- git-annex-metadata-gui
- python3.13-acme-tiny
- python3.13-datalad
- python3.13-datalad-gooey-unstable
- python3.13-datalad-next
- python3.13-git-annex-adapter
- python3.13-heudiconv
- python3.14-acme-tiny
- python3.14-datalad
- python3.14-datalad-gooey-unstable
- python3.14-datalad-next
- python314Packages.fuse
- python3.14-git-annex-adapter
- python3.14-heudiconv

In bup it's an optional dependency, so it can be removed.

That said, from a user perspective, you're taking away functionality for no real benefit. Yes, it's unmaintained, but it has been so for years with no particular issues. If there are no known security issues, I would al least try to contact upstream to see if they can switch to fuse3 before dropping the package.
