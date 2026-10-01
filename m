From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 01 Oct 2026 16:30:53 +0000
Message-ID: <569044.c5935823779@nixpkgs.nixlore.dev>
In-Reply-To: <569044@nixpkgs.nixlore.dev>
References: <569044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569044#issuecomment-5935823779
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these logs look like you just need to backport something like https://github.com/ceph/ceph/commit/91231d89b2d8af6a101b0ceb85c8e1e472cc2eb3

something as simple as this should get past at least this first set of errors (though there may be more later on, i haven't checked)
```patch
diff --git a/src/common/Formatter.h b/src/common/Formatter.h
index 05814ec66c..9d11133d69 100644
--- a/src/common/Formatter.h
+++ b/src/common/Formatter.h
@@ -5,6 +5,7 @@
 
 #include "include/buffer_fwd.h"
 
+#include <cstdint>
 #include <deque>
 #include <fstream>
 #include <functional>
```
