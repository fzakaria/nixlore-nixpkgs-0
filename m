From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sun, 20 Sep 2026 05:33:08 +0000
Message-ID: <559244.r5259643571@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#pullrequestreview-5259643571
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As discussed in https://github.com/NixOS/nixpkgs/pull/560805, removing `0001-Don-t-try-to-unmount-nix-or-nix-store.patch` breaks shutdown scripts. Similarly, I am not convinced we actually test enough to be confident that `0003-add-rootprefix-to-lookup-dir-paths.patch` can be dropped. There's *a lot of stuff* in `PREFIX "/lib/"` and I'm very uncomfortable removing this patch on the basis that the existing tests pass. Someone needs to actually look through there to make sure there's nothing to break that we simply aren't testing yet.
