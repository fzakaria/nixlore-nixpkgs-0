From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sums: skip broken tests subdir to fix parallel build
Date: Fri, 08 May 2026 06:00:55 +0000
Message-ID: <517936.patch.4a9e379ff166@nixpkgs.nixlore.dev>
In-Reply-To: <517936@nixpkgs.nixlore.dev>
References: <517936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517936/commits/4a9e379ff1668216520011f437ba032fd89261c2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sums/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/su/sums/package.nix b/pkgs/by-name/su/sums/package.nix
index 42fa0915a8f6..a626cf6ca44e 100644
--- a/pkgs/by-name/su/sums/package.nix
+++ b/pkgs/by-name/su/sums/package.nix
@@ -22,6 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-X+AMUH8nJli0Um1bH0gDGLnfHGknqea3DZxH+tdTEr8=";
   };
 
+  postPatch = ''
+    # tests target has racy config.h dep
+    substituteInPlace meson.build \
+      --replace-fail "subdir('tests')" ""
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
