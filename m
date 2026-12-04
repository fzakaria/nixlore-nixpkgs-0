From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgphoto2, mtools, passt, sane-backends: enable strictDeps
Date: Fri, 04 Dec 2026 20:21:06 +0000
Message-ID: <597400.c7423173404@nixpkgs.nixlore.dev>
In-Reply-To: <597400@nixpkgs.nixlore.dev>
References: <597400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597400#issuecomment-7423173404
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

umm ok the changing part is a `.note.gnu.build-id` :/

```fish
$ for after in result-after-2/bin/*
      if test -L $after
          continue
      end
      set before (echo $after | sd after before)
      echo diff $before $after
      riff (readelf --notes --wide $before | psub) (readelf --notes --wide $after | psub)
      echo
  end
```
```diff
diff result-before-2/bin/passt result-after-2/bin/passt
@@ -1,7 +1,7 @@
 Displaying notes found in: .note.gnu.build-id
   Owner                Data size       Description
-  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 960c542045dff2dbc07a73453e109d92216691e2
+  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 891a17b5119c3fa5c52fe3d0ef37c32b42c5f944

diff result-before-2/bin/passt-repair result-after-2/bin/passt-repair
@@ -1,7 +1,7 @@
 Displaying notes found in: .note.gnu.build-id
   Owner                Data size       Description
-  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: b6e0d234d8bf36979503e3efa957be7164f5108d
+  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 3857b33b2372ee097619beff83e92ee4d7c4acb7

diff result-before-2/bin/passt.avx2 result-after-2/bin/passt.avx2
@@ -1,7 +1,7 @@
 Displaying notes found in: .note.gnu.build-id
   Owner                Data size       Description
-  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 28e2b9c4ca967ad197f045b84139104c03728b5e
+  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 09ac98ceaf1a362057a77fe070f1c426718ba38d

diff result-before-2/bin/pesto result-after-2/bin/pesto
@@ -1,7 +1,7 @@
 Displaying notes found in: .note.gnu.build-id
   Owner                Data size       Description
-  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 7b4626e68507769f49281144bbaa611c81e610dd
+  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 5488ad908e2f5529acd2370635a65e730e1ed387

diff result-before-2/bin/qrap result-after-2/bin/qrap
@@ -1,7 +1,7 @@
 Displaying notes found in: .note.gnu.build-id
   Owner                Data size       Description
-  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 0ed291605555fd818d629291b44f6f92c7ab6d66
+  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: bfee9cbc8066eb329bfb40175ccc82fa47a9065a
```

could it be that passt is not reproducible?
