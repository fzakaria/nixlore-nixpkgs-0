From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_rebuild_Nixos_due_to_Emacs_org_ELPA_package_u?= =?utf-8?q?navailable_upstream?=
Date: Wed, 17 Dec 2025 15:21:56 +0000
Message-ID: <465282.c3665841404@nixpkgs.nixlore.dev>
In-Reply-To: <465282@nixpkgs.nixlore.dev>
References: <465282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465282#issuecomment-3665841404
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @alyssais for re-opening this.

I also notice this when upgrading my systems today. I use `nixos-unstable`.

For GNU ELPA packages, when there is a new version released, the previously latest version will be compressed and will still be available for some time.  After org-9.7.39 is released, the url for org-9.3.38 is changed from https://elpa.gnu.org/packages/org-9.7.38.tar to https://elpa.gnu.org/packages/org-9.7.38.tar.lz.  We deal with this fallback in https://github.com/NixOS/nixpkgs/blob/68f48a6295d7c9e1086b6122f255194874bd0c83/pkgs/applications/editors/emacs/elisp-packages/fetchelpa.nix#L16, which seems broken now.  Needs further investigation.

In the meantime, it's time to do another [elisp package bump][1], which will temporarily fix this issue.  Here is the [process][2].  I am a bit busy recently but I'll try to make it  happen.  Helps are welcome.  cc @AndersonTorres @panchoh 

Of course, the most simple temporary fix is to bump the `org` itself.

[1]: https://github.com/NixOS/nixpkgs/pull/450556
[2]: https://github.com/NixOS/nixpkgs/pull/412569#issuecomment-2924461614
