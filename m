From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains.*-oss: mark as insecure
Date: Sat, 25 Jul 2026 21:12:05 +0000
Message-ID: <545759.patch.6466a6cb4354@nixpkgs.nixlore.dev>
In-Reply-To: <545759@nixpkgs.nixlore.dev>
References: <545759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545759/commits/6466a6cb43549672d4ff41b0c041b24897f357ff
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/ides/idea-oss.nix    | 6 ++++++
 pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
index 3654469d56ea..4eb704ac3204 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
@@ -70,5 +70,11 @@ mkJetBrainsProduct {
     ];
     license = lib.licenses.asl20;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
+    knownVulnerabilities = [
+      ''
+        This version of IDEA has multiple known security vulnerabilities, see NIXPKGS-2026-2269: https://tracker.security.nixos.org/issues/NIXPKGS-2026-2269.
+        The package `jetbrains.idea-oss` is currently not receiving updates in nixpkgs, consider using `jetbrains.idea`.
+      ''
+    ];
   };
 }
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index d8ef51c64488..68c8bd2b3357 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -63,6 +63,12 @@ in
     ];
     license = lib.licenses.asl20;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
+    knownVulnerabilities = [
+      ''
+        This version of PyCharm has multiple known security vulnerabilities, see NIXPKGS-2026-2269: https://tracker.security.nixos.org/issues/NIXPKGS-2026-2269.
+        The package `jetbrains.pycharm-oss` is currently not receiving updates in nixpkgs, consider using `jetbrains.pycharm`.
+      ''
+    ];
   };
 }).overrideAttrs
   pyCharmCommonOverrides
