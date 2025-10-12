From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tasksh: add cmakeFlags for CMake >= 3.5
Date: Sun, 12 Oct 2025 13:15:23 +0000
Message-ID: <451341.patch.f6b4bf1e962c@nixpkgs.nixlore.dev>
In-Reply-To: <451341@nixpkgs.nixlore.dev>
References: <451341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451341/commits/f6b4bf1e962cee5532370332a09298ca73bff3bf
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #451335

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/ta/tasksh/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/tasksh/package.nix b/pkgs/by-name/ta/tasksh/package.nix
index 55a4f6f7e854..9d0e252df021 100644
--- a/pkgs/by-name/ta/tasksh/package.nix
+++ b/pkgs/by-name/ta/tasksh/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
   buildInputs = [ readline ];
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    # Fix the build with CMake 4.
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   meta = with lib; {
     description = "REPL for taskwarrior";
     homepage = "http://tasktools.org";
