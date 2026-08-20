From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka-unwrapped: Fix repl
Date: Thu, 20 Aug 2026 14:54:20 +0000
Message-ID: <554714.patch.89f628d29dac@nixpkgs.nixlore.dev>
In-Reply-To: <554714@nixpkgs.nixlore.dev>
References: <554714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554714/commits/89f628d29dac2eb43081d76a925f57d9d413d98e
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babashka-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/babashka-unwrapped/package.nix b/pkgs/by-name/ba/babashka-unwrapped/package.nix
index 2e5045d65184..cf4e9c77f06f 100644
--- a/pkgs/by-name/ba/babashka-unwrapped/package.nix
+++ b/pkgs/by-name/ba/babashka-unwrapped/package.nix
@@ -19,6 +19,7 @@ buildGraalvmNativeImage (finalAttrs: {
 
   extraNativeImageBuildArgs = [
     "-H:+ReportExceptionStackTraces"
+    "-H:+SharedArenaSupport"
     "--no-fallback"
     "--native-image-info"
     "--enable-preview"
