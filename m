From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-conduit: default database backend to rocksdb on 27.05 or later
Date: Thu, 17 Sep 2026 09:35:16 +0000
Message-ID: <475068.c5712179831@nixpkgs.nixlore.dev>
In-Reply-To: <475068@nixpkgs.nixlore.dev>
References: <475068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475068#issuecomment-5712179831
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been coming back to this PR a bit a few times now, and tbh I'm a bit scared to merge it. I expect there to be at least a couple dozen people running an instance of this on the unstable branch, and a subset of those with a completely fresh `stateVersion`. In their case, a rebuild would cause the program to suddenly reinitialize with a new database. Since the newly initialized server now would think it's in 0 rooms, I'm guessing it wouldn't accept incoming federation, and that editing the database provider back to sqlite would allow the previous instance to backfill once restarted, but I'm not 100% sure on that part.

I've been looking through the docs to look for guidelines or conventions about changes that affect state, but the only relevant docs I seemed to find was [a vague note about the `master` branch being free to break as long as you add a release note about it](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#breaking-changes). This didn't really address any difference between breaking changes that only break module options and the IMO more dangerous ones that affect state.

Do you think you could prepare a quick heads up for https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/ at least?
