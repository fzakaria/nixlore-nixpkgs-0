From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matlab-language-server: 1.1.6 -> 1.3.9
Date: Tue, 31 Mar 2026 06:19:27 +0000
Message-ID: <505198.patch.b4640df6948e@nixpkgs.nixlore.dev>
In-Reply-To: <505198@nixpkgs.nixlore.dev>
References: <505198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505198/commits/b4640df6948e37ad4b41d8be245c5d497ec45265
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/matlab-language-server/package.nix     | 24 ++++++-------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ma/matlab-language-server/package.nix b/pkgs/by-name/ma/matlab-language-server/package.nix
index 8a8b47900c58..37de8f543b19 100644
--- a/pkgs/by-name/ma/matlab-language-server/package.nix
+++ b/pkgs/by-name/ma/matlab-language-server/package.nix
@@ -2,39 +2,29 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
-buildNpmPackage {
+buildNpmPackage (finalAttrs: {
   pname = "matlab-language-server";
-  version = "1.1.6";
+  version = "1.3.9";
 
   src = fetchFromGitHub {
     owner = "mathworks";
     repo = "matlab-language-server";
-    # Upstream doesn't tag commits unfortunately, but lists versions and dates
-    # in README... See complaint at:
-    # https://github.com/mathworks/MATLAB-language-server/issues/24
-    rev = "c8c901956e3bbfbd6eab440a1b60c3fe016cf567";
-    hash = "sha256-D03gXyrvPYOMkJI2YuHfPAnWdXTz5baemykQ5j9L0rs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V4CW7mC3F4L7yqpB4AhpLNtOAaEGIWT8AMWCJkTHepI=";
   };
-  patches = [
-    # https://github.com/mathworks/MATLAB-language-server/pull/23
-    (fetchpatch {
-      url = "https://github.com/mathworks/MATLAB-language-server/commit/56374de620b4855529c4136539f52ab6030e2c92.patch";
-      hash = "sha256-F38ATP+eap0SnxQoib1JwIvNCFfB7g8EtXI9+iK5+HA=";
-    })
-  ];
 
-  npmDepsHash = "sha256-P3MSrwk6FVt4lK58pjwy0YOg2UZI0TG8uXjqCPudgTE=";
+  npmDepsHash = "sha256-eN6Z/UhzovwJh8EoCTuDnhsYyOxY9/fxOkPf0TqIg3k=";
 
   npmBuildScript = "package";
 
   meta = {
     description = "Language Server for MATLAB® code";
     homepage = "https://github.com/mathworks/MATLAB-language-server";
+    changelog = "https://github.com/mathworks/MATLAB-language-server/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ doronbehar ];
     mainProgram = "matlab-language-server";
   };
-}
+})
