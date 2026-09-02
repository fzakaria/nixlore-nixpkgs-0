From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuke-references: replace perl with sed, add tests and documentation
Date: Wed, 02 Sep 2026 08:24:07 +0000
Message-ID: <549486.rc3912159491@nixpkgs.nixlore.dev>
In-Reply-To: <549486.rc3886860180@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev> <549486.rc3886860180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486#discussion_r3912159491
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -103,3 +103,61 @@ replaceVarsWith {
> [...]
> +
> +`nuke-refs [-e <path>]... file...` replaces unwanted references in each `file` in place.
> +Pass one or more `-e path` arguments to keep certain store paths from being replaced.
> +
> +::: {.note}
> +`nuke-refs` replaces the 32-character hash of each store path with `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee` and keeps the rest of the path.
> +
> +`-e` only matches on the hash, not the derivation name.

Not necessarily replacing, but rather matching. Before inspecting the implementation I thought that nuke-refs matched on the entire name. I made that misconception because we are passing both the hash and the derivation name to `-e`, only for it to ignore the name and only care about the hash.

Under normal circumstances, there *shouldn't* be any reason for two store items with different names to ever have the same hash, which probably makes this distinction unimportant. But IIRC closure copying from trusted users and similar actions may spoof hashes (or register them in some sort of exemption list?). Maybe it's not something worth thinking too much about while writing these docs though?
