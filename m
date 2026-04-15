From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: stabilize fetchpatch GitHub compare URLs
Date: Wed, 15 Apr 2026 05:47:23 +0000
Message-ID: <509752.c4249572820@nixpkgs.nixlore.dev>
In-Reply-To: <509752@nixpkgs.nixlore.dev>
References: <509752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509752#issuecomment-4249572820
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How was this PR checked? The GitHub `/{owner}/{repo}/compare/{old}..[.]{new}.diff` endpoint doesn't even take `?full_index=1`. It returns the short hashes regardless:

```console
$ curl -s 'https://github.com/yandex/gixy/compare/6f68624a7540ee51316651bda656894dc14c9a3e...b1c6899b3733b619c244368f0121a01be028e8c2.diff?full_index=1' | head
diff --git a/requirements.dev.txt b/requirements.dev.txt
index ea9085ea..4bbb3d5a 100644
--- a/requirements.dev.txt
+++ b/requirements.dev.txt
@@ -1,5 +1,4 @@
-nose>=1.3.7
-mock>=2.0.0
+pytest>=7.0.0
 coverage>=4.3
 flake8>=3.2
```
