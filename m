From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfarranger: fix startup with inherited Python environments
Date: Tue, 13 Oct 2026 18:21:44 +0000
Message-ID: <573552.c6152266492@nixpkgs.nixlore.dev>
In-Reply-To: <573552@nixpkgs.nixlore.dev>
References: <573552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573552#issuecomment-6152266492
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I we start doing this kind of `unset` in wrappers, we should probably do it everywhere. Besides, packages from other distributions are likely to also be affected. This leads me to think that it is the responsibility of the caller not to pollute PYTHONPATH, and not from the package to defensively assume PYTHONPATH is incorrect, but not, say, PATH, or DISPLAY.
What do you think?
