From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] verapdf: use __structuredAttrs and strictDeps
Date: Thu, 28 May 2026 01:34:40 +0000
Message-ID: <525083.patch.e9d620e19f6b@nixpkgs.nixlore.dev>
In-Reply-To: <525083@nixpkgs.nixlore.dev>
References: <525083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525083/commits/e9d620e19f6bd981733e5e47d452bf5ffe9aa5d2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verapdf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
index 2c9a5e42565e..2cb5874cc115 100644
--- a/pkgs/by-name/ve/verapdf/package.nix
+++ b/pkgs/by-name/ve/verapdf/package.nix
@@ -14,6 +14,7 @@
 maven.buildMavenPackage rec {
   pname = "verapdf" + lib.optionalString (withGui && !withCli) "-gui";
   version = "1.30.1";
+  __structuredAttrs = true;
 
   mvnParameters =
     "-pl '!installer' -Dverapdf.timestamp=1980-01-01T00:00:02Z -Dproject.build.outputTimestamp=1980-01-01T00:00:02Z "
@@ -38,6 +39,8 @@ maven.buildMavenPackage rec {
 
   mvnHash = "sha256-hY+zPuSujMr3RntuLOZVEN8GN4n8201+S5OYvwB1+j4=";
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     makeWrapper
     stripJavaArchivesHook
