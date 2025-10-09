From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Thu, 09 Oct 2025 20:15:38 +0000
Message-ID: <449896.c3387358150@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3387358150
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff is also given by the CI:
```patch
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b9c6cf6d..8949a67fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6,7 +6,8 @@
 #
 # For more details, please see the Python section in the Nixpkgs manual.
 
-self: super: with self;
+self: super:
+with self;
 
 # Import packages from by-name structure
 (import ./by-name-overlay.nix ../development/python-modules/by-name self super)
@@ -34,7 +35,6 @@ self: super: with self;
 
   # by_regex ensures inherit statements are sorted after the (first) attribute name that is inherited.
   # keep-sorted start block=yes newline_separated=yes by_regex=["(?:inherit\\s+\\([^)]+\\)\\n?\\s*)?(.+)"]
-
   adios2 = toPythonModule (
     pkgs.adios2.override {
       python3Packages = self;
```
