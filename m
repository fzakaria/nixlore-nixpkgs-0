From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpid-cpp: fix build by adding -std=gcc++17
Date: Fri, 02 Oct 2026 12:40:49 +0000
Message-ID: <569433.patch.0f2a29dbbdde@nixpkgs.nixlore.dev>
In-Reply-To: <569433@nixpkgs.nixlore.dev>
References: <569433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569433/commits/0f2a29dbbdde6092044bf5a6614419906d01ff5b
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpid-cpp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/qp/qpid-cpp/package.nix b/pkgs/by-name/qp/qpid-cpp/package.nix
index 0c0096291847..6ac7bf74f474 100644
--- a/pkgs/by-name/qp/qpid-cpp/package.nix
+++ b/pkgs/by-name/qp/qpid-cpp/package.nix
@@ -53,6 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = toString (
     [
       "-Wno-error=maybe-uninitialized"
+      "-Wno-template-body"
+      "-Wno-mismatched-new-delete"
+      "-Wno-unused-but-set-variable"
+      "-Wno-free-nonheap-object"
+      "-Wno-uninitialized"
+      "-std=gnu++17"
     ]
     ++ lib.optionals stdenv.cc.isGNU [
       "-Wno-error=deprecated-copy"
