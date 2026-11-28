From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shattered-pixel-dungeon: fix darwin sandbox build
Date: Sat, 28 Nov 2026 22:40:01 +0000
Message-ID: <594760.patch.d0fb99203352@nixpkgs.nixlore.dev>
In-Reply-To: <594760@nixpkgs.nixlore.dev>
References: <594760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594760/commits/d0fb99203352053d8cc3bf5a41e768f1f64f76a6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
index 9c2a4b12d5c9..507ff5624779 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
@@ -85,6 +85,11 @@ stdenv.mkDerivation (
 
     __darwinAllowLocalNetworking = true;
 
+    # the gradle daemon is unreachable over IPv6 in the darwin sandbox
+    env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+      JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+    };
+
     nativeBuildInputs = [
       gradle
       perl
