From: =?utf-8?q?Justin_Lex-Hammarskj=C3=B6ld?= <mail+github@jlh.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: enable support for user namespaces
Date: Sun, 07 Sep 2025 15:34:26 +0000
Message-ID: <440973.patch.225a76138e09@nixpkgs.nixlore.dev>
In-Reply-To: <440973@nixpkgs.nixlore.dev>
References: <440973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440973/commits/225a76138e09edcd4b27d79e8b48f29452dadc9c
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/builder.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index 41dcb8722d34..eb6f6be02935 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -68,6 +68,7 @@ lib:
   socat,
   sqlite,
   stdenv,
+  su,
   systemdMinimal,
   util-linuxMinimal,
   yq-go,
@@ -371,6 +372,7 @@ buildGoModule (finalAttrs: {
     conntrack-tools
     runc
     bash
+    su
   ];
 
   k3sKillallDeps = [
