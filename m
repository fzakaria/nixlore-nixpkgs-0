From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 18 Mar 2026 08:09:07 +0000
Message-ID: <494583.c4080508792@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4080508792
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. The fix is likely just wrapping the binary for the dashboard (and maybe other components as well) to include the custom python env in the PATH

First of all, I want to state that I am absolutely apathetic on how to solve that particular issue because I have a feeling no matter which way we choose, we'll run into issues down the line anyway ^^

That out of the way, [the culprit in this particular instance](https://github.com/ceph/ceph/blob/70f8415b300f041766fa27faf7d5472699e32388/src/python-common/ceph/cryptotools/remote.py#L65) seems to me – someone who has next to zero clue about nixpkgs' handling of python versions – a little bit unreliable even in regards to other distros.
Python has had support for multiple installed versions for quite a long time, or at least I vaguely remember doing a good ol' `eselect python` back on Gentoo when I first got into Linux and Python 2 was.… a little less dead than it is now.
So Ceph relying on "python3" being the correct one seems brittle.

example suggestion for using the correct interpreter
```diff
diff --git a/src/python-common/ceph/cryptotools/remote.py b/src/python-common/ceph/cryptotools/remote.py
index 2574b4ecdac..e4efe56466f 100644
--- a/src/python-common/ceph/cryptotools/remote.py
+++ b/src/python-common/ceph/cryptotools/remote.py
@@ -23,6 +23,7 @@ from typing import List, Union, Dict, Any, Optional, Tuple
 import json
 import logging
 import subprocess
+import sys

 from .caller import CryptoCaller, CryptoCallError

@@ -62,7 +63,7 @@ class ProcessCryptoCaller(CryptoCaller):
             _input = None
         else:
             _input = input_data.encode()
-        cmd = ['python3', '-m', _ctmodule] + list(args)
+        cmd = [sys.executable, '-m', _ctmodule] + list(args)
         logger.warning('CryptoCaller will run: %r', cmd)
         try:
             return subprocess.run(
```
As little as I know about Python development, it seems odd on some level to call the interpreter directly anyway, so while the above may have positive effects I still question the way the code goes about it.
This is even more true since [Python has facilities to fork properly](https://docs.python.org/3/library/multiprocessing.html#contexts-and-start-methods), with the *spawn* method being the logical choice for this (though *forkserver* might work too).
I am really confused about the design choice here to be perfectly honest.
If anyone can find some solid info on why *multiprocessing* wasn't used, please let me know.
Either way that's a much bigger change than adding the interpreter to the *PATH* or anything similar.

@notgne2: thank you for the feedback! If you have the means to do so, could you maybe test the following? I'm not sure I'd want to merge that change, but I kind of want to know whether it works.

example suggestions for using the correct interpreter: nixpkgs edition
```patch
diff --git a/pkgs/by-name/ce/ceph/patches/cryptotools-interpreter-location.patch b/pkgs/by-name/ce/ceph/patches/cryptotools-interpreter-location.patch
new file mode 100644
index 000000000000..2a98385b5746
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/patches/cryptotools-interpreter-location.patch
@@ -0,0 +1,37 @@
+From 91f6c5cd04d2e1c8da3710c44728ceaaf9966d26 Mon Sep 17 00:00:00 2001
+From: benaryorg <binary@benary.org>
+Date: Wed, 18 Mar 2026 07:06:27 +0000
+Subject: [PATCH] python-common/cryptotools: dynamic interpreter exe
+
+Since Python has support for multiple versions being installed in parallel, as well as there being no guarantee for *python3* to be on the *PATH*, it seems reasonable to make sure that the exact same interpreter is used for the subprocess as the running process.
+There may be other issues on systems where the existing code causes unexpected behaviour (such as module paths, etc.), however none of those have been hit so far.
+
+Signed-off-by: benaryorg <binary@benary.org>
+---
+ src/python-common/ceph/cryptotools/remote.py | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/src/python-common/ceph/cryptotools/remote.py b/src/python-common/ceph/cryptotools/remote.py
+index 2574b4ecdac215624e43312a799564dfed81d4fe..e4efe56466fe1b7e1a786eda2041180aca6186ed 100644
+--- a/src/python-common/ceph/cryptotools/remote.py
++++ b/src/python-common/ceph/cryptotools/remote.py
+@@ -23,6 +23,7 @@ from typing import List, Union, Dict, Any, Optional, Tuple
+ import json
+ import logging
+ import subprocess
++import sys
+
+ from .caller import CryptoCaller, CryptoCallError
+
+@@ -62,7 +63,7 @@ class ProcessCryptoCaller(CryptoCaller):
+             _input = None
+         else:
+             _input = input_data.encode()
+-        cmd = ['python3', '-m', _ctmodule] + list(args)
++        cmd = [sys.executable, '-m', _ctmodule] + list(args)
+         logger.warning('CryptoCaller will run: %r', cmd)
+         try:
+             return subprocess.run(
+--
+2.53.0
+
diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
index ca0ef850f14e..5c445461eb34 100644
--- a/pkgs/by-name/ce/ceph/src.nix
+++ b/pkgs/by-name/ce/ceph/src.nix
@@ -28,6 +28,8 @@ stdenvNoCC.mkDerivation (final: {
       url = "https://github.com/ceph/ceph/pull/66794.diff?full_index=1";
       hash = "sha256-+OrG9JpMOfZwtzAPJkBrzt+8BGKKiNjQMMpkJSHpGFo=";
     })
+    # fixes issues when python3 is not on the PATH
+    ./patches/cryptotools-interpreter-location.patch
   ];

   dontFixup = true;
```
@josh: thank you very much for working on this! Since you seem to be already working on it I'll leave my hands off the issue for now.[^mp-code] If there's any progress feel free to ping me and I'll cherry-pick your commits over (don't worry, I'll leave authorship intact, you'll get the credit ^^) so we can get this merged in one chunk.

[^mp-code]: Though I can't quite guarantee I won't try to rewrite the Python code to use *multiprocessing*, if I do that it'll be upstream development though, not part of *nixpkgs*.
