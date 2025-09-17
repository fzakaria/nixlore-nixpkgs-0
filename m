From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Wed, 17 Sep 2025 14:45:42 +0000
Message-ID: <435964.rc2355787643@nixpkgs.nixlore.dev>
In-Reply-To: <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2355787643
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix

> CGit offers snapshot support, but it is optional and is not a API interface. Considering that GNU expects distributions to download from their release mirrors

I do not see why cgit snapshot is not an interface.

Release tarballs on the mirrors do not cover all use cases.  Here is an [example][1].

> we can't rely on CGit in the same way one can rely on Gitea/GitLab/GitHub.

Agreeed.  More context: https://github.com/NixOS/nixpkgs/pull/427024#issuecomment-3094840946

But does this lead to the removal of `fetchFromSavannah`?  I do not think so.  Instead, I think this means we should only use `fetchFromSavannah` when necessary.  So we should modify the doc to tell users to only use `fetchFromSavannah` when necessary.

[1]: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294682124
