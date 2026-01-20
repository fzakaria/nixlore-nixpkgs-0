From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*-oss: update script: make maven dependency list stable
Date: Tue, 20 Jan 2026 22:04:16 +0000
Message-ID: <480804.rc2710233826@nixpkgs.nixlore.dev>
In-Reply-To: <480804.patch.02edf751595b@nixpkgs.nixlore.dev>
References: <480804@nixpkgs.nixlore.dev> <480804.patch.02edf751595b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480804#discussion_r2710233826
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
> @@ -30,7 +31,7 @@ def add_entries(sources, targets, hashes):
>          if path == target["@url"]:
>              raise ValueError(f"Unexpected target path {path}")
>  
> -        hashes.append({"url": url, "hash": artefact["sha256sum"], "path": path})
> +        bisect.insort(hashes, {"url": url, "hash": artefact["sha256sum"], "path": path}, key=lambda e: e["url"])

Docs: https://docs.python.org/3/library/bisect.html#bisect.insort

<blockquote>
Similar to `insort_left()` <https://docs.python.org/3/library/bisect.html#bisect.insort_left>, but inserting *x* in *a* after any existing
entries of *x*.
This function first runs `bisect_right()` <https://docs.python.org/3/library/bisect.html#bisect.bisect_right> to locate an insertion point.
Next, it runs the `insert()` <https://docs.python.org/3/library/stdtypes.html#sequence.insert> method on *a* to insert *x* at the
appropriate position to maintain sort order.
To support inserting records in a table, the *key* function (if any) is
applied to *x* for the search step but not for the insertion step.
Keep in mind that the *O*(log *n*) search is dominated by the slow *O*(*n*)
insertion step.

**Changed in version 3.10: **Added the *key* parameter.

</blockquote>
