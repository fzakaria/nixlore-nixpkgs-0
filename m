From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tkey-ssh-agent: Add versionCheckHook
Date: Wed, 12 Nov 2025 22:01:44 +0000
Message-ID: <461060.patch.4a1ff22bb2cb@nixpkgs.nixlore.dev>
In-Reply-To: <461060@nixpkgs.nixlore.dev>
References: <461060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461060/commits/4a1ff22bb2cbb721189ff9a64f1ca7d863d73c0d
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkey-ssh-agent/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tk/tkey-ssh-agent/package.nix b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
index 75df2b843ee7..36deda847925 100644
--- a/pkgs/by-name/tk/tkey-ssh-agent/package.nix
+++ b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
@@ -5,6 +5,7 @@
   gitUpdater,
   testers,
   tkey-ssh-agent,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -38,6 +39,11 @@ buildGoModule rec {
     };
   };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "SSH Agent for TKey, the flexible open hardware/software USB security key";
     homepage = "https://tillitis.se/app/tkey-ssh-agent/";
