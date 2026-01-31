From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: move top-level override into package.nix
Date: Sat, 31 Jan 2026 19:09:59 +0000
Message-ID: <485702.patch.6c1a74cf269a@nixpkgs.nixlore.dev>
In-Reply-To: <485702@nixpkgs.nixlore.dev>
References: <485702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485702/commits/6c1a74cf269a590a97235cbecdb24c61a34a72cf
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rucio/package.nix | 8 +++-----
 pkgs/top-level/all-packages.nix   | 6 ------
 2 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ru/rucio/package.nix b/pkgs/by-name/ru/rucio/package.nix
index c50e22324b5c..f20e5cf3e5e6 100644
--- a/pkgs/by-name/ru/rucio/package.nix
+++ b/pkgs/by-name/ru/rucio/package.nix
@@ -1,5 +1,3 @@
-{ python3Packages }:
-
-with python3Packages;
-
-toPythonApplication rucio
+# Pinned to python 3.12 while python313Packages.future does not evaluate and
+# until https://github.com/CZ-NIC/pyoidc/issues/649 is resolved
+{ python312Packages }: with python312Packages; toPythonApplication rucio
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa357ead5f9b..eebaab497105 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3541,12 +3541,6 @@ with pkgs;
 
   rsibreak = libsForQt5.callPackage ../applications/misc/rsibreak { };
 
-  rucio = callPackage ../by-name/ru/rucio/package.nix {
-    # Pinned to python 3.12 while python313Packages.future does not evaluate and
-    # until https://github.com/CZ-NIC/pyoidc/issues/649 is resolved
-    python3Packages = python312Packages;
-  };
-
   rubocop = rubyPackages.rubocop;
 
   ruby-lsp = rubyPackages.ruby-lsp;
