From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs.formats.ini: expose section type
Date: Mon, 03 Aug 2026 05:53:08 +0000
Message-ID: <548689.patch.ac87710ee1df@nixpkgs.nixlore.dev>
In-Reply-To: <548689@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689/commits/ac87710ee1df02508513dd0bad487ba5b32541e5
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats/ini/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats/ini/default.nix b/pkgs/pkgs-lib/formats/ini/default.nix
index dd9e37be6391..6cd205a1555c 100644
--- a/pkgs/pkgs-lib/formats/ini/default.nix
+++ b/pkgs/pkgs-lib/formats/ini/default.nix
@@ -124,7 +124,10 @@ in
     {
       type = attrsOf (iniSection atom);
 
-      lib.types.atom = atom;
+      lib.types = {
+        inherit atom;
+        section = iniSection atom;
+      };
 
       generate =
         name: value:
