From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] audit: 4.1.0 -> 4.1.1, enable uring support and bash completions
Date: Sun, 03 Aug 2025 17:10:38 +0000
Message-ID: <429438.c3148567494@nixpkgs.nixlore.dev>
In-Reply-To: <429438@nixpkgs.nixlore.dev>
References: <429438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429438#issuecomment-3148567494
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be awesome if we could add a disallowedRequisites to the `lib` output so that we won't silently reintroduce bash. Thinking of this basically (not a blocker for this PR ofc): 

```patch
+  __structuredAttrs = true;
+
+  outputChecks.lib.disallowedRequisites = [
+    bash
+    bashNonInteractive
+  ];
```
