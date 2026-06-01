From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Mon, 01 Jun 2026 00:51:04 +0000
Message-ID: <526068.c4588780859@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4588780859
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhhh, no, I don't think so. Fundamentally what needs to happen is you need to interleave list items with non-list attr values. You can probably do that by flattening lists in-place when formatting attrsets, but that's a bit more duplicated logic.

Or, honestly, to cover probably all *reasonable* use cases you treat a list as primitive if it contains at least one (or all) primitive items (in addition to just strings). That would be the easy way to implement this on top of what you have right now. It won't handle the "mixed k=v/{} blocks in a single list" case but I don't think anyone is ever going to do that in a way, especially not in a way that it would break something if we don't order them correctly.
