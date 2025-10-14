From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] bustools: fix build
Date: Tue, 14 Oct 2025 06:57:37 +0000
Message-ID: <451892.patch.38ae2a8fe89f@nixpkgs.nixlore.dev>
In-Reply-To: <451892@nixpkgs.nixlore.dev>
References: <451892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451892/commits/38ae2a8fe89f0c9e36cb998b9cebd541d1128208
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bustools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bu/bustools/package.nix b/pkgs/by-name/bu/bustools/package.nix
index d42e48bf131f..4951b32c5115 100644
--- a/pkgs/by-name/bu/bustools/package.nix
+++ b/pkgs/by-name/bu/bustools/package.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.8.12)' \
+      'cmake_minimum_required(VERSION 3.5)'
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = bustools;
     command = "bustools version";
