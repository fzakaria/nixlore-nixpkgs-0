From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gnat15Packages.gnatprove: fix build on `aarch64-linux`
Date: Fri, 22 May 2026 17:38:03 +0000
Message-ID: <523094.patch.f1840faeb1c8@nixpkgs.nixlore.dev>
In-Reply-To: <523094@nixpkgs.nixlore.dev>
References: <523094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523094/commits/f1840faeb1c85b0d53c7e705e38d83de62bdcbda
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: sempiternal-aurora <78790545+sempiternal-aurora@users.noreply.github.com>
---
 pkgs/development/ada-modules/gnatprove/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
index 2eba4ae77a11..d4e39a3506d1 100644
--- a/pkgs/development/ada-modules/gnatprove/default.nix
+++ b/pkgs/development/ada-modules/gnatprove/default.nix
@@ -86,6 +86,9 @@ let
       patches = [
         # Disable Coq related targets which are missing in the fsf-15 branch
         ./0001-fix-install-fsf-15.patch
+
+        # Suppress warnings on aarch64: https://github.com/AdaCore/spark2014/issues/54
+        ./0002-mute-aarch64-warnings.patch
       ];
       commit_date = "2025-06-10";
     };
