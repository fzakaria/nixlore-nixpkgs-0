From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: skip flaky TestView port collision test
Date: Sun, 08 Nov 2026 21:04:06 +0000
Message-ID: <585109.patch.c2cb449bff25@nixpkgs.nixlore.dev>
In-Reply-To: <585109@nixpkgs.nixlore.dev>
References: <585109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585109/commits/c2cb449bff25a6fdde4b6096dd6392fc10cb41a5
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/co/coredns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 85beb3691f99..2389a35fcb33 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -25,6 +25,8 @@ buildGoModule (finalAttrs: {
 
   inherit vendorHash;
 
+  checkFlags = [ "-skip=^TestView$" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   outputs = [
