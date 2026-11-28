From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.union: Backport fix for systemsettings crash
Date: Sat, 28 Nov 2026 13:10:52 +0000
Message-ID: <594566.patch.b4d36c4382b3@nixpkgs.nixlore.dev>
In-Reply-To: <594566@nixpkgs.nixlore.dev>
References: <594566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594566/commits/b4d36c4382b310d2bb2b8cbed79f223fbbfc78de
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/union/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/kde/plasma/union/default.nix b/pkgs/kde/plasma/union/default.nix
index 11e082b0b161..51d3c0410e64 100644
--- a/pkgs/kde/plasma/union/default.nix
+++ b/pkgs/kde/plasma/union/default.nix
@@ -1,6 +1,16 @@
 {
   mkKdeDerivation,
+  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "union";
+
+  patches = [
+    # https://bugs.kde.org/show_bug.cgi?id=528917
+    # Drop when 6.8.4 lands
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/union/-/commit/192f393d77d183a007521436914b8c189a0c655b.patch";
+      hash = "sha256-LSpXkgcDRWjJIGkvwLZ7rlkdRwU9UTJkCG2Fzqt0eVU=";
+    })
+  ];
 }
