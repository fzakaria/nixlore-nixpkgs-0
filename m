From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: 1.4.0 -> 2.0.0
Date: Sun, 08 Feb 2026 17:05:55 +0000
Message-ID: <487772.r3769971839@nixpkgs.nixlore.dev>
In-Reply-To: <487772@nixpkgs.nixlore.dev>
References: <487772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487772#pullrequestreview-3769971839
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I started working on this myself before I noticed that you had already opened a PR. Thank you; both of us ended up with the exact patch. I built and tested the program, and it seems to work fine.

---

NB: I noticed that the build leaks a `git2` binary, perhaps we could extend the clean-up logic in `postInstall` along the lines of

```diff
   postInstall = ''
-    # Those are not program libs, just some Qt5 libs that the build system leaks for some reason
+    # Those are not program libs, just some Qt libs that the build system leaks for some reason
     rm -rf $out/{include,lib}
+    # Similarly, the build leaks a copy of git2
+    rm -rf $out/bin/git2
   '';
```

It seems like nothing in the final binaries references this file. We don't have to remove it right now, I'm just leaving it here as a comment.

Reviewed-by: phijor <phijor@users.noreply.github.com>
