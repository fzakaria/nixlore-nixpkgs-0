From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python313Packages.ciscoconfparse2: mark as broken
Date: Sun, 03 Aug 2025 06:34:28 +0000
Message-ID: <430542.patch.8c34ca893acc@nixpkgs.nixlore.dev>
In-Reply-To: <430542@nixpkgs.nixlore.dev>
References: <430542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430542/commits/8c34ca893accb7a77529616e5f8228c50411cacb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing support for hier_config > 3
https://github.com/mpenning/ciscoconfparse2/issues/19
---
 pkgs/development/python-modules/ciscoconfparse2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ciscoconfparse2/default.nix b/pkgs/development/python-modules/ciscoconfparse2/default.nix
index 3134599b8b40..731c78292b68 100644
--- a/pkgs/development/python-modules/ciscoconfparse2/default.nix
+++ b/pkgs/development/python-modules/ciscoconfparse2/default.nix
@@ -84,5 +84,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/mpenning/ciscoconfparse2/blob/${src.tag}/CHANGES.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
+    # https://github.com/mpenning/ciscoconfparse2/issues/19
+    broken = lib.versionAtLeast hier-config.version "3";
   };
 }
