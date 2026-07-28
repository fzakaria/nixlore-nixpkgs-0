From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tumiki-fighters: fix build with ldc 1.42.0
Date: Tue, 28 Jul 2026 14:51:10 +0000
Message-ID: <546711.patch.d75de015adf0@nixpkgs.nixlore.dev>
In-Reply-To: <546711@nixpkgs.nixlore.dev>
References: <546711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546711/commits/d75de015adf09ac862c3f83e62f6a856c6d3d300
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ldc-1.42.0-dangling-else.patch            | 23 +++++++++++++++++++
 pkgs/by-name/tu/tumiki-fighters/package.nix   |  4 ++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/tu/tumiki-fighters/ldc-1.42.0-dangling-else.patch

diff --git a/pkgs/by-name/tu/tumiki-fighters/ldc-1.42.0-dangling-else.patch b/pkgs/by-name/tu/tumiki-fighters/ldc-1.42.0-dangling-else.patch
new file mode 100644
index 000000000000..67e924d9946a
--- /dev/null
+++ b/pkgs/by-name/tu/tumiki-fighters/ldc-1.42.0-dangling-else.patch
@@ -0,0 +1,23 @@
+diff --git a/src/abagames/tf/stuckenemy.d b/src/abagames/tf/stuckenemy.d
+index a90d1f1003..cd20d291e6 100644
+--- a/src/abagames/tf/stuckenemy.d
++++ b/src/abagames/tf/stuckenemy.d
+@@ -217,11 +217,13 @@
+     cnt++;
+     int mp = 1;
+     int sen = SoundManager.Se.STUCK_BONUS;
+-    if (manager.mode == GameManager.Mode.EXTRA)
+-      if (stuckEnemies.pullInRatio >= 1)
+-	mp = 5;
+-      else
+-	sen = SoundManager.Se.STUCK_BONUS_PUSHIN;
++    if (manager.mode == GameManager.Mode.EXTRA) {
++      if (stuckEnemies.pullInRatio >= 1) {
++	mp = 5;
++      } else {
++	sen = SoundManager.Se.STUCK_BONUS_PUSHIN;
++      }
++    }
+     if (tumikiSet.fireScoreInterval > 0 &&
+ 	(cnt % tumikiSet.fireScoreInterval) == 0 &&
+ 	!field.checkHit(pos)) {
diff --git a/pkgs/by-name/tu/tumiki-fighters/package.nix b/pkgs/by-name/tu/tumiki-fighters/package.nix
index 4ae532628e11..ab5cc71ea3bd 100644
--- a/pkgs/by-name/tu/tumiki-fighters/package.nix
+++ b/pkgs/by-name/tu/tumiki-fighters/package.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     (debianPatch "dlang_v2" "1isnvbl3bjnpyphji8k3fl0yd1z4869h0lai143vpwgj6518lpg4")
     (debianPatch "gdc-8" "1md0zwmv50jnak5g9d93bglv9v4z41blinjii6kv3vmgjnajapzj")
     (debianPatch "gcc12" "sha256-3ZFsI2Q4zCT591qCOu2iT2edE52DfO2pUySnMMBhNIQ=")
+
+    # ldc 1.42.0 gains stricter checking of ambiguous "else" clauses for if
+    # statements, so we add braces in order to disambiguate.
+    ./ldc-1.42.0-dangling-else.patch
   ];
 
   postPatch = ''
