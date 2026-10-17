From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] sdkmanager: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:34 +0000
Message-ID: <575218.patch.7048620f150f@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/7048620f150f91e54d8c6d9dd3bd3529cd4b0f4a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdkmanager/package.nix | 1 +
 pkgs/top-level/all-packages.nix        | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sd/sdkmanager/package.nix

diff --git a/pkgs/by-name/sd/sdkmanager/package.nix b/pkgs/by-name/sd/sdkmanager/package.nix
new file mode 100644
index 000000000000..2b42b1d9a74a
--- /dev/null
+++ b/pkgs/by-name/sd/sdkmanager/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.sdkmanager
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12628e48c957..a3ee7fd6ebd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -980,8 +980,6 @@ with pkgs;
 
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
-  sdkmanager = with python3Packages; toPythonApplication sdkmanager;
-
   shaperglot = with python3Packages; toPythonApplication shaperglot;
 
   ufolint = with python3Packages; toPythonApplication ufolint;
