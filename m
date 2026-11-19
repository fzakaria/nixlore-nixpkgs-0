From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 03:28:16 +0000
Message-ID: <590151.r5968842190@nixpkgs.nixlore.dev>
In-Reply-To: <590151@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#pullrequestreview-5968842190
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This makes the option docs far too verbose. Almost no one should really be enabling this option, instead they should be (as already in the doc) using `zfs_force=1` to temporarily enable it on an as-needed basis.

And really we should fix (at least) the installer to export the pool on shutdown to avoid the most common innocuous case.

---

The main issue with the existing doc is that “You should only need to do this after unclean shutdowns.” is incorrect, and we should just fix that, and ThinkChaos’s comment does that and clarifies the situation that causes this. Perhaps a reference that it is the equivalent of `zpool import -f` and to see `man zpool-import` would be helpful to defer to upstream’s docs a bit.
