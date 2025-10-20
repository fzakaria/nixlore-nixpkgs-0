From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracefilegen: fix build with cmake4
Date: Mon, 20 Oct 2025 17:15:49 +0000
Message-ID: <453913.patch.9dad938c5872@nixpkgs.nixlore.dev>
In-Reply-To: <453913@nixpkgs.nixlore.dev>
References: <453913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453913/commits/9dad938c5872a230e4e276fc3e1a891c446e4964
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracefilegen/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/tracefilegen/package.nix b/pkgs/by-name/tr/tracefilegen/package.nix
index df37c0d8256e..d67b26451c2a 100644
--- a/pkgs/by-name/tr/tracefilegen/package.nix
+++ b/pkgs/by-name/tr/tracefilegen/package.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
     cp -ar $src/Documentation/html $out/share/doc/${pname}-${version}/.
   '';
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.2)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     description = "Automatically generate all types of basic memory management operations and write into trace files";
     mainProgram = "TraceFileGen";
