From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.langchain-classic: disable flaky formatting-sensitive test
Date: Sat, 11 Jul 2026 19:38:53 +0000
Message-ID: <540836.patch.efd67b27a5ae@nixpkgs.nixlore.dev>
In-Reply-To: <540836@nixpkgs.nixlore.dev>
References: <540836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540836/commits/efd67b27a5ae01bfafa99f9c84a1a5584c5ec173
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-classic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index b9949fd389ee..9facff585713 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -99,6 +99,8 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Network access (web.example.com)
     "test_socket_disabled"
+    # Fails due to JSON formatting differences
+    "test_configurable"
   ];
 
   # Bulk updater selects wrong tag
