From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] biliass: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:59 +0000
Message-ID: <575218.patch.1389a64b822e@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/1389a64b822e7ac8ba3b5f39a6db1241f7bb7690
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biliass/package.nix | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bi/biliass/package.nix

diff --git a/pkgs/by-name/bi/biliass/package.nix b/pkgs/by-name/bi/biliass/package.nix
new file mode 100644
index 000000000000..7a718810dc03
--- /dev/null
+++ b/pkgs/by-name/bi/biliass/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.biliass
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11e5d14b506d..27973ed9a640 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1307,8 +1307,6 @@ with pkgs;
   metricbeat = metricbeat7;
   packetbeat = packetbeat7;
 
-  biliass = with python3.pkgs; toPythonApplication biliass;
-
   charles = charles5;
   inherit (callPackages ../applications/networking/charles { })
     charles3
