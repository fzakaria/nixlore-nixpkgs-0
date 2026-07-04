From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl/mirrors: add mirrors for https://kernel.org/pub
Date: Sat, 04 Jul 2026 03:23:57 +0000
Message-ID: <538298.patch.eb9361fd38bb@nixpkgs.nixlore.dev>
In-Reply-To: <538298@nixpkgs.nixlore.dev>
References: <538298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538298/commits/eb9361fd38bba420ec225b85830114c1fa8f1337
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream kernel tarballs are deleted: https://lwn.net/Articles/1081015/ and still restoring by now
Many mirrors including currently listed ones are automatically syncing with upstream so they get affected too.

These mirrors are found by searching `inurl:pub/linux/kernel`, `inurl:linux/kernel/v6.x` and https://mirrors.cernet.edu.cn/list/kernel
then filtered out mirrors that has no `/software` tree as there's 3 usages in nixpkgs: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22mirror%3A%2F%2Fkernel%2Fsoftware%22&type=code
---
 pkgs/build-support/fetchurl/mirrors.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 5d7ebc7cd87b..af02e9bd9177 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -122,6 +122,17 @@
     "https://cdn.kernel.org/pub/"
     "http://linux-kernel.uio.no/pub/"
     "ftp://ftp.funet.fi/pub/mirrors/ftp.kernel.org/pub/"
+    "https://mirrors.mit.edu/kernel/"
+    "https://ftp.metu.edu.tr/pub/mirrors/ftp.kernel.org/pub/"
+    "https://ftp.iij.ad.jp/pub/"
+    "https://mirror.yandex.ru/pub/"
+    "https://mirror.math.princeton.edu/pub/kernel/"
+    "https://ftp.cvut.cz/pub/"
+    "https://ftp.iitm.ac.in/kernel/"
+    "https://ftp.riken.jp/Linux/kernel.org/"
+    "https://mirrors.hust.edu.cn/kernel.org/"
+    "https://mirrors.ustc.edu.cn/kernel.org/"
+    "https://mirror.nju.edu.cn/kernel.org/"
   ];
 
   # MySQL
