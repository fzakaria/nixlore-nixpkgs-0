From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nootka: fix build with cmake4
Date: Thu, 23 Oct 2025 18:59:05 +0000
Message-ID: <454992.patch.1bb9574ac842@nixpkgs.nixlore.dev>
In-Reply-To: <454992@nixpkgs.nixlore.dev>
References: <454992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454992/commits/1bb9574ac84270bc01f508953df418f1b230552c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nootka/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/no/nootka/package.nix b/pkgs/by-name/no/nootka/package.nix
index 7640384181eb..2df4170944e4 100644
--- a/pkgs/by-name/no/nootka/package.nix
+++ b/pkgs/by-name/no/nootka/package.nix
@@ -45,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DENABLE_PULSEAUDIO=ON"
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = {
     description = "Application for practicing playing musical scores and ear training";
     mainProgram = "nootka";
