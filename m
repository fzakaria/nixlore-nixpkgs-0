From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cleanlab: mark as broken (incompatible with datasets 4.0.0)
Date: Mon, 15 Sep 2025 21:43:47 +0000
Message-ID: <443271.patch.0a3ce757a8e4@nixpkgs.nixlore.dev>
In-Reply-To: <443271@nixpkgs.nixlore.dev>
References: <443271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443271/commits/0a3ce757a8e45abdc89142077addeb7cd7ac6556
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cleanlab/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
index b2cb9fe03e30..fc66e6ffbbfa 100644
--- a/pkgs/development/python-modules/cleanlab/default.nix
+++ b/pkgs/development/python-modules/cleanlab/default.nix
@@ -114,5 +114,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/cleanlab/cleanlab/releases/tag/v${version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ happysalada ];
+    # cleanlab is incompatible with datasets>=4.0.0
+    # cleanlab/datalab/internal/data.py:313: AssertionError
+    # https://github.com/cleanlab/cleanlab/issues/1244
+    broken = lib.versionAtLeast datasets.version "4.0.0";
   };
 }
