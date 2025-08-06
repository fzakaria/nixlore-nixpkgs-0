From: "Justin Bassett" <Bassett.JustinT@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: Add libGL as shared library for Idea IDEs
Date: Wed, 06 Aug 2025 14:27:55 +0000
Message-ID: <431467.patch.6943708b94f3@nixpkgs.nixlore.dev>
In-Reply-To: <431467@nixpkgs.nixlore.dev>
References: <431467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431467/commits/6943708b94f385744f5264b04afcbcdf0e316abf
X-GitHub-Login: JBassett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index b3e504f12cdb..080a9c3ab943 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -135,7 +135,13 @@ let
     mkJetBrainsProduct (
       args
       // {
-        extraLdPath = [ zlib ];
+        extraLdPath = [
+          zlib
+        ]
+        ++ lib.optionals (stdenv.hostPlatform.isLinux) [
+          # Gemini Plugin uses skiko which requires libGL
+          libGL
+        ];
         extraWrapperArgs = [
           ''--set M2_HOME "${maven}/maven"''
           ''--set M2 "${maven}/maven/bin"''
