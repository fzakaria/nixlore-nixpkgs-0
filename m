From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.githubkit: fix build with uv_build 0.9.0
Date: Tue, 07 Oct 2025 16:57:21 +0000
Message-ID: <449568.patch.98b7ba06e353@nixpkgs.nixlore.dev>
In-Reply-To: <449568@nixpkgs.nixlore.dev>
References: <449568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449568/commits/98b7ba06e3536eac547bd928060765b208274958
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/githubkit/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index de3e186bba64..34868273a87e 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -3,6 +3,7 @@
   anyio,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   hishel,
   httpx,
   pydantic,
@@ -26,6 +27,14 @@ buildPythonPackage rec {
     hash = "sha256-4THc5BNQGSrpf3Y3OoFisywEdKp8ZgNjle4yvVLUy1A=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "uv-build.patch";
+      url = "https://github.com/yanyongyu/githubkit/commit/2817664d904541242d4cedf7aae85cd4c4b606e2.patch?full_index=1";
+      hash = "sha256-mmtjlebHZpHX457frSOe88tsUo7iNdSIUynGZjcjuw4=";
+    })
+  ];
+
   pythonRelaxDeps = [ "hishel" ];
 
   build-system = [ uv-build ];
