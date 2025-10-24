From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlroots_0_19: backport patch to fix crash in wlr_backend_commit
Date: Fri, 24 Oct 2025 01:42:15 +0000
Message-ID: <455097.patch.125ffaaa3b34@nixpkgs.nixlore.dev>
In-Reply-To: <455097@nixpkgs.nixlore.dev>
References: <455097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455097/commits/125ffaaa3b34494763a187424c4650146a941bce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused issues with sway, which would cause it to crash.

(cherry picked from commit 842503c1c31c4f442c4467e4d08ddc3d90bf01c0)
---
 pkgs/development/libraries/wlroots/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 1c14b4d1af85..d497049120c0 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -175,5 +175,14 @@ in
     extraBuildInputs = [
       lcms2
     ];
+    patches = [
+      (fetchpatch {
+        # https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_requests/5134
+        # > backend, output: send commit events after applying all in wlr_backend_commit()
+        # fixes potential crash in sway. Remove once a new release is made of wlroots
+        url = "https://gitlab.freedesktop.org/wlroots/wlroots/-/commit/7392b3313a7b483c61f4fea648ba8f2aa4ce8798.patch";
+        sha256 = "sha256-SK463pnIX2qjwRblCJRbvJeZTL6wAXho6wBIJ10OuNk=";
+      })
+    ];
   };
 }
