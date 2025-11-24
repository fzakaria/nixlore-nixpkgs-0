From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] wsjtz: don't use wsjtx update script
Date: Mon, 24 Nov 2025 19:05:46 +0000
Message-ID: <464656.patch.6f8a482024a2@nixpkgs.nixlore.dev>
In-Reply-To: <464656@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656/commits/6f8a482024a22fdf84b12a07370e81fee42262e6
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsjtz/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
index ad44eebb5b8f..715b1b60f03b 100644
--- a/pkgs/by-name/ws/wsjtz/package.nix
+++ b/pkgs/by-name/ws/wsjtz/package.nix
@@ -19,6 +19,9 @@ wsjtx.overrideAttrs (
       mv $out/bin/wsjtx_app_version $out/bin/wsjtz_app_version
     '';
 
+    # Source isn't available in Git.
+    passthru = lib.removeAttrs old.passthru [ "updateScript" ];
+
     meta = {
       description = "WSJT-X fork, primarily focused on automation and enhanced functionality";
       homepage = "https://sourceforge.net/projects/wsjt-z/";
