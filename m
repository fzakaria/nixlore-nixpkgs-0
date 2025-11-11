From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torcheval: disable auto-upgrade
Date: Tue, 11 Nov 2025 11:46:46 +0000
Message-ID: <460641.patch.5d3ee5d1f058@nixpkgs.nixlore.dev>
In-Reply-To: <460641@nixpkgs.nixlore.dev>
References: <460641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460641/commits/5d3ee5d1f058f178498e631b44c92caca2b180e7
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torcheval/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
index 8dcc5f6bbe2f..12e28344f615 100644
--- a/pkgs/development/python-modules/torcheval/default.nix
+++ b/pkgs/development/python-modules/torcheval/default.nix
@@ -13,6 +13,9 @@ let
   pname = "torcheval";
   version = "0.0.7";
 in
+
+# nixpkgs-update: no auto update
+# upstream is missing the tag, so r-ryantm is attempting downgrades, e.g. #460611
 buildPythonPackage {
   inherit pname version;
   pyproject = true;
