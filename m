From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] uv-sort: unbreak
Date: Mon, 25 Aug 2025 07:46:27 +0000
Message-ID: <436707.patch.b3ee7ce66f58@nixpkgs.nixlore.dev>
In-Reply-To: <436707@nixpkgs.nixlore.dev>
References: <436707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436707/commits/b3ee7ce66f58982ed6695b486d4f1d8c7e6b6fc2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv-sort/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/uv/uv-sort/package.nix b/pkgs/by-name/uv/uv-sort/package.nix
index ed3e901a7efc..2e6cd323b6a5 100644
--- a/pkgs/by-name/uv/uv-sort/package.nix
+++ b/pkgs/by-name/uv/uv-sort/package.nix
@@ -17,6 +17,11 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-umKMcQcQST0bBGf7ZXxNcWq/5/ht3jp+3JVjowBdeO0=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"packaging~=24.1"' '"packaging"'
+  '';
+
   build-system = with python3Packages; [
     hatchling
     uv-dynamic-versioning
