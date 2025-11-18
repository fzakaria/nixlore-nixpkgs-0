From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] packet: add firewall settings notice
Date: Tue, 18 Nov 2025 03:47:24 +0000
Message-ID: <462769.patch.048a0c307845@nixpkgs.nixlore.dev>
In-Reply-To: <462769@nixpkgs.nixlore.dev>
References: <462769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462769/commits/048a0c307845b3e612b5fe0f9b1bf77bd3f30b2b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packet/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
index 08c4ce6fce25..9d16483a21b6 100644
--- a/pkgs/by-name/pa/packet/package.nix
+++ b/pkgs/by-name/pa/packet/package.nix
@@ -73,6 +73,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Quick Share client for Linux";
+    longDescription = ''
+      Packet requires opening firewall port to transfer files.
+      On NixOS, you can use {option}`programs.packet.enable` option.
+      On non-NixOS, you can either disable firewall, or enable
+      "Static Network Port" in Preferences and allow TCP port for
+      corresponding "Port Number" in your firewall settings.
+    '';
     homepage = "https://github.com/nozwock/packet";
     changelog = "https://github.com/nozwock/packet/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
