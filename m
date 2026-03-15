From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mismatch between build-time and runtime for some Emacs builtin packages
Date: Sun, 15 Mar 2026 20:11:44 +0000
Message-ID: <483425.c4063799671@nixpkgs.nixlore.dev>
In-Reply-To: <483425@nixpkgs.nixlore.dev>
References: <483425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483425#issuecomment-4063799671
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is especially tricky because sometimes the version in Emacs is newer than the one in ELPA. For instance, project-0.11.2 is in emacs-git, while project-0.11.1 is in ELPA. Manually including flymake here will cause project/eldoc/xref to also come from ELPA. We can probably get the ELPA maintainer to update it though.

I think generally we should try to just use the builtin version unless something is especially broken. Generally, packages should trey to maintain compatibility with the latest released Emacs version.
