From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobby: 50.0.2 -> 51.0.2
Date: Tue, 20 Oct 2026 08:32:56 +0000
Message-ID: <573337.c6286874238@nixpkgs.nixlore.dev>
In-Reply-To: <573337@nixpkgs.nixlore.dev>
References: <573337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573337#issuecomment-6286874238
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do interpret this correctly? Updating this application should not affect others, right? Would it be possible to exempt bobby from the list of applications ryantm i not allowed to update, so that further claude based PRs are not opened instead? :D

The skiplist [looks for `teams.gnome`](https://github.com/NixOS/nixpkgs-update/blob/e19b771893ebfc1c8a11e3b38870b21d4b88756f/src/Skiplist.hs#L219) and will skip packages that include it. Since `teams.gnome-circle` is also (unintentionally) matched by this, packages maintained by it are also skipped. Maybe matching for something like `[ lib.teams.gnome ]` is more reliable.
