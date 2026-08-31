From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] srt: enable structuredAttrs, use tag/hash
Date: Mon, 31 Aug 2026 09:42:22 +0000
Message-ID: <558318.patch.a1c497ad0e89@nixpkgs.nixlore.dev>
In-Reply-To: <558318@nixpkgs.nixlore.dev>
References: <558318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558318/commits/a1c497ad0e8957248c81e2fae2581fd3b1e2faf0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srt/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sr/srt/package.nix b/pkgs/by-name/sr/srt/package.nix
index d8093826bbe9..7021a2f3b6ab 100644
--- a/pkgs/by-name/sr/srt/package.nix
+++ b/pkgs/by-name/sr/srt/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Haivision";
     repo = "srt";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fdgj6URuMaem+ZVy7D8Hnf2Ev1HindevdvX0xyxCL4M=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fdgj6URuMaem+ZVy7D8Hnf2Ev1HindevdvX0xyxCL4M=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-UCMAKE_INSTALL_LIBDIR"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Secure, Reliable, Transport";
     homepage = "https://github.com/Haivision/srt";
