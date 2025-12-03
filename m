From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia_111{,-bin}: mark as vulnerable
Date: Wed, 03 Dec 2025 20:05:06 +0000
Message-ID: <467581.patch.b683de5023b8@nixpkgs.nixlore.dev>
In-Reply-To: <467581@nixpkgs.nixlore.dev>
References: <467581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467581/commits/b683de5023b8e82455247904438c5d19907c08be
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

julia 1.11 is EOL since a month ago [1]
I went for this approach as no other version will become EOL in the
support period of NixOS 25.05 or 25.11.

[1] https://endoflife.date/julia

Not-cherry-picked-because: julia_111 gets dropped on `master` instead.
---
 pkgs/development/compilers/julia/generic-bin.nix | 5 +++++
 pkgs/development/compilers/julia/generic.nix     | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index 5190ba3226bf..080b403e92d0 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -153,5 +153,10 @@ stdenv.mkDerivation {
       "aarch64-darwin"
     ];
     mainProgram = "julia";
+    knownVulnerabilities = lib.optionals (lib.versions.majorMinor version == "1.11") [
+      ''
+        julia 1.11 has reached its end-of-life. Please use a supported version.
+      ''
+    ];
   };
 }
diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index d1a51e9994ef..4b43b980f3da 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -165,5 +165,10 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
       "aarch64-linux"
     ];
+    knownVulnerabilities = lib.optionals (lib.versions.majorMinor version == "1.11") [
+      ''
+        julia 1.11 has reached its end-of-life. Please use a supported version.
+      ''
+    ];
   };
 }
