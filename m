From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Sat, 20 Dec 2025 17:34:12 +0000
Message-ID: <444543.c3677981538@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3677981538
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a nix side of things I think we could implement a more safer variant of deduplication based on reflinks. Nowadays ZFS also supports it via block cloning since 2.2 (https://github.com/openzfs/zfs/issues/405). This seems like a safer option to default to when supported.

EDIT: It would be quite hard to make the GC work though, since link count is what currently determines if the link can be yeeted.
