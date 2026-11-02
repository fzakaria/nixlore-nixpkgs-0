From: "decentstates" <ds@decentstat.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clj-kondo: 2026.08.04 -> 2026.10.26
Date: Mon, 02 Nov 2026 06:18:20 +0000
Message-ID: <582103.patch.125339920466@nixpkgs.nixlore.dev>
In-Reply-To: <582103@nixpkgs.nixlore.dev>
References: <582103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582103/commits/12533992046607a20f01919a3f0d326069f27368
X-GitHub-Login: decentstates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clj-kondo/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cl/clj-kondo/package.nix b/pkgs/by-name/cl/clj-kondo/package.nix
index 2296d7d353e0..4cd0be80e3b7 100644
--- a/pkgs/by-name/cl/clj-kondo/package.nix
+++ b/pkgs/by-name/cl/clj-kondo/package.nix
@@ -7,21 +7,16 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "clj-kondo";
-  version = "2026.08.04";
+  version = "2026.10.26";
 
   src = fetchurl {
     url = "https://github.com/clj-kondo/clj-kondo/releases/download/v${finalAttrs.version}/clj-kondo-${finalAttrs.version}-standalone.jar";
-    sha256 = "sha256-iElpFiQzzKwbYKi7gIRXc81C38ix3s4vvuEwcP0gos0=";
+    sha256 = "sha256-KC6xS0cFL3Iw+jLdJfpLQAZRAbnoeVT0IY+FUPAMpmc=";
   };
 
   extraNativeImageBuildArgs = [
     "-H:+ReportExceptionStackTraces"
     "--no-fallback"
-    # GraalVM >= 25.1 removed @AutomaticFeature discovery, so the bundled
-    # graal-build-time feature no longer runs and the binary crashes at
-    # startup. Register it explicitly. Remove once a release carrying
-    # https://github.com/clj-kondo/clj-kondo/pull/2949 is packaged.
-    "--features=InitAtBuildTimeFeature"
   ];
 
   doInstallCheck = true;
