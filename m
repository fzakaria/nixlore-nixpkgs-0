From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.etebase: use system libsodium
Date: Sun, 08 Nov 2026 12:58:10 +0000
Message-ID: <584939.patch.4d70a0bdbbf9@nixpkgs.nixlore.dev>
In-Reply-To: <584939@nixpkgs.nixlore.dev>
References: <584939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584939/commits/4d70a0bdbbf9f3a9890e514ecd1f841e4135ff19
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/etebase/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
index f714a9dfd2b9..6eb1c584e54f 100644
--- a/pkgs/development/python-modules/etebase/default.nix
+++ b/pkgs/development/python-modules/etebase/default.nix
@@ -8,6 +8,7 @@
   rustc,
   rustfmt,
   setuptools-rust,
+  libsodium,
   openssl,
   msgpack,
   nixosTests,
@@ -40,7 +41,10 @@ buildPythonPackage rec {
     rustc
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libsodium
+    openssl
+  ];
 
   propagatedBuildInputs = [ msgpack ];
 
