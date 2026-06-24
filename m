From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.skorch: re-enable on darwin
Date: Wed, 24 Jun 2026 19:15:45 +0000
Message-ID: <535046.patch.b3f0f9057fa4@nixpkgs.nixlore.dev>
In-Reply-To: <535046@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046/commits/b3f0f9057fa40226c7192faea38e94158a1ae8d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skorch/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
index ede1c6551fa4..e3380eb8166e 100644
--- a/pkgs/development/python-modules/skorch/default.nix
+++ b/pkgs/development/python-modules/skorch/default.nix
@@ -90,10 +90,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/skorch-dev/skorch/blob/master/CHANGES.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ bcdarwin ];
-    badPlatforms = [
-      # Most tests fail with:
-      # Fatal Python error: Segmentation fault
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 }
