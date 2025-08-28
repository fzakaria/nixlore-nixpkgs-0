From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.beetcamp: override beets with correct pythonPackages
Date: Thu, 28 Aug 2025 10:50:23 +0000
Message-ID: <437881.patch.9d297032b8db@nixpkgs.nixlore.dev>
In-Reply-To: <437881@nixpkgs.nixlore.dev>
References: <437881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437881/commits/9d297032b8db9ed914dd996b417887f4856cae9f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f45c475922e..11df5f941d06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1801,7 +1801,11 @@ self: super: with self; {
 
   bech32 = callPackage ../development/python-modules/bech32 { };
 
-  beetcamp = callPackage ../development/python-modules/beetcamp { };
+  beetcamp = callPackage ../development/python-modules/beetcamp {
+    beets = pkgs.beets.override {
+      python3Packages = self;
+    };
+  };
 
   beewi-smartclim = callPackage ../development/python-modules/beewi-smartclim { };
 
