From: "byteforge38" <stormcraft318@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stdenv: add comment explaining replaceStdenv fallback
Date: Mon, 12 Jan 2026 04:57:37 +0000
Message-ID: <479234.patch.d4e55d835ee3@nixpkgs.nixlore.dev>
In-Reply-To: <479234@nixpkgs.nixlore.dev>
References: <479234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479234/commits/d4e55d835ee3e7f62c4c670128e9eaa574c141cc
X-GitHub-Login: byteforge38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 53f63245c919..3cbe274a2f0e 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -43,6 +43,7 @@ in
 # Select the appropriate stages for the platform `system'.
 if crossSystem != localSystem || crossOverlays != [ ] then
   stagesCross
+# The `or null` fallback is needed for contexts that don't use the module system (e.g. tarball builds).
 else if (config.replaceStdenv or null) != null then
   stagesCustom
 else if localSystem.isLinux then
