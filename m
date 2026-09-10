From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tcpcrypt: add group for system user
Date: Thu, 10 Sep 2026 12:35:29 +0000
Message-ID: <561903.patch.08eff957e7ee@nixpkgs.nixlore.dev>
In-Reply-To: <561903@nixpkgs.nixlore.dev>
References: <561903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561903/commits/08eff957e7ee14d6134062ac77da04e0b55cecd8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tcpcrypt.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/tcpcrypt.nix b/nixos/modules/services/networking/tcpcrypt.nix
index 374255fec55a..73662eb51143 100644
--- a/nixos/modules/services/networking/tcpcrypt.nix
+++ b/nixos/modules/services/networking/tcpcrypt.nix
@@ -37,9 +37,13 @@ in
 
     users.users.tcpcryptd = {
       uid = config.ids.uids.tcpcryptd;
+      group = "tcpcryptd";
+      isSystemUser = true;
       description = "tcpcrypt daemon user";
     };
 
+    users.groups.tcpcryptd = { };
+
     systemd.services.tcpcrypt = {
       description = "tcpcrypt";
 
