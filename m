From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dpkg: Setup hook cannot handle multiple sources
Date: Wed, 29 Oct 2025 09:13:27 +0000
Message-ID: <456643.c3460506340@nixpkgs.nixlore.dev>
In-Reply-To: <456643@nixpkgs.nixlore.dev>
References: <456643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456643#issuecomment-3460506340
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conceptually, this is solved with a simple:

```patch
diff --git a/pkgs/by-name/dp/dpkg/setup-hook.sh b/pkgs/by-name/dp/dpkg/setup-hook.sh
index 326f06eff318..057c98d1ee29 100644
--- a/pkgs/by-name/dp/dpkg/setup-hook.sh
+++ b/pkgs/by-name/dp/dpkg/setup-hook.sh
@@ -7,6 +7,6 @@ _tryDpkgDeb() {
     #
     # We instead only use dpkg-deb to extract the tarfile containing the files
     # we want from the .deb, then finish extracting with tar directly.
-    mkdir root
+    mkdir -p root
     dpkg-deb --fsys-tarfile "$curSrc" | tar --extract --directory=root
 }
```

... @hacker1024 could you please put together a reproduction to verify and see if this fixes it?

If so, go ahead and file a PR directly and I'll approve.
