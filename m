From: "ayu" <tfeayush@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agentty: set strictDeps + __structuredAttrs (nixpkgs-vet)
Date: Tue, 07 Jul 2026 00:20:58 +0000
Message-ID: <539107.patch.2cc781beaf50@nixpkgs.nixlore.dev>
In-Reply-To: <539107@nixpkgs.nixlore.dev>
References: <539107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539107/commits/2cc781beaf50cc69cd86bc62998858dfefee84e8
X-GitHub-Login: 1ay1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agentty/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ag/agentty/package.nix b/pkgs/by-name/ag/agentty/package.nix
index 3a49cc9a0e2b..3766b05d0e34 100644
--- a/pkgs/by-name/ag/agentty/package.nix
+++ b/pkgs/by-name/ag/agentty/package.nix
@@ -39,6 +39,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       inherit (choice) hash;
     };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   dontUnpack = true;
   dontStrip = true;
 
