From: "Cryolitia PukNgae" <cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wfview: fix build on Qt 6.11.1
Date: Fri, 16 Oct 2026 11:14:34 +0000
Message-ID: <574802.patch.9697854dea17@nixpkgs.nixlore.dev>
In-Reply-To: <574802@nixpkgs.nixlore.dev>
References: <574802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574802/commits/9697854dea1755964d85a7ac7d9bd77fd7150314
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://gitlab.com/eliggett/wfview/-/merge_requests/51
Close: https://github.com/NixOS/nixpkgs/issues/562961
Not-cherry-picked-because: patch mismatch
---
 pkgs/by-name/wf/wfview/fix-qt-6.11.patch | 24 ++++++++++++++++++++++++
 pkgs/by-name/wf/wfview/package.nix       |  3 +++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/wf/wfview/fix-qt-6.11.patch

diff --git a/pkgs/by-name/wf/wfview/fix-qt-6.11.patch b/pkgs/by-name/wf/wfview/fix-qt-6.11.patch
new file mode 100644
index 000000000000..32a1b24ed33e
--- /dev/null
+++ b/pkgs/by-name/wf/wfview/fix-qt-6.11.patch
@@ -0,0 +1,24 @@
+From: Cryolitia PukNgae <cryolitia@gmail.com>
+Subject: [PATCH] Backport Qt 6.11.1 compatibility fix to wfview 2.11
+
+Adapt upstream commit b26c898c219df8935dcb85969465ed995f64d875 to
+the source layout and surrounding context in wfview 2.11.
+
+QMultiMap::remove compares values through a const iterator in Qt 6.11.1
+and later. Make queueItem's equality operator callable on const values.
+
+Upstream: https://gitlab.com/eliggett/wfview/-/merge_requests/51
+Fixes: https://github.com/NixOS/nixpkgs/issues/562961
+
+diff --git a/cachingqueue.h b/cachingqueue.h
+--- a/cachingqueue.h
++++ b/cachingqueue.h
+@@ -39,7 +39,7 @@ struct queueItem {
+     uchar receiver;
+     bool recurring;
+     qint64 id = QDateTime::currentMSecsSinceEpoch();
+-    bool operator==(const queueItem& lhs)
++    bool operator==(const queueItem& lhs) const
+     {
+         return (lhs.command == command && lhs.receiver == receiver && lhs.recurring == recurring);
+     }
diff --git a/pkgs/by-name/wf/wfview/package.nix b/pkgs/by-name/wf/wfview/package.nix
index 80913e12940d..6ebda7310bc3 100644
--- a/pkgs/by-name/wf/wfview/package.nix
+++ b/pkgs/by-name/wf/wfview/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Remove syscalls during build to make it reproducible
     # We also need to adjust some header paths for darwin
     ./remove-hard-encodings.patch
+
+    # Backport https://gitlab.com/eliggett/wfview/-/merge_requests/51 to 2.11
+    ./fix-qt-6.11.patch
   ];
 
   buildInputs = [
