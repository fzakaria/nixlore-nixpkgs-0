From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.xgrammar: mark as broken on aarch64-linux
Date: Mon, 25 Aug 2025 00:11:58 +0000
Message-ID: <436613.patch.8ff9a3635c4d@nixpkgs.nixlore.dev>
In-Reply-To: <436613@nixpkgs.nixlore.dev>
References: <436613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436613/commits/8ff9a3635c4d848d9946de07e1521b1e5cfe8d1e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xgrammar/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index c7f26b35eb41..ef67d4b22abd 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -96,6 +96,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/mlc-ai/xgrammar/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     badPlatforms = [
+      # error: ‘operator delete’ called on unallocated object ‘result’ [-Werror=free-nonheap-object]
+      "aarch64-linux"
+
       # clang++: error: unsupported option '-ffat-lto-objects' for target 'arm64-apple-darwin'
       # idem for 'x86_64-apple-darwin'
       lib.systems.inspect.patterns.isDarwin
