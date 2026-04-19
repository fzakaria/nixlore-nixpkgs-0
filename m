From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-panel-with-applets: fix buildInputs for structuredAttrs
Date: Sun, 19 Apr 2026 09:53:41 +0000
Message-ID: <511335.patch.a98a091c4229@nixpkgs.nixlore.dev>
In-Reply-To: <511335@nixpkgs.nixlore.dev>
References: <511335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511335/commits/a98a091c42290b435648caf4464525183d44381c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using forEach/map over selectedApplets we end up with nested lists of
their build inputs, but buildInputs should be one flat list.

If __structuredAttrs are enabled, this means the list array cannot be
exported to a bash array as-is and is an empty array instead.

Fix this by using concatMap instead.
---
 pkgs/by-name/ma/mate-panel-with-applets/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mate-panel-with-applets/package.nix b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
index 438e55635153..a3a52ced0d43 100644
--- a/pkgs/by-name/ma/mate-panel-with-applets/package.nix
+++ b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs =
-    lib.forEach selectedApplets (x: x.buildInputs)
+    lib.concatMap (x: x.buildInputs) selectedApplets
     ++ selectedApplets
     ++ [ mate-panel ]
     ++ mate-panel.buildInputs
