From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.cvxoptdes: fix build
Date: Tue, 08 Dec 2026 09:41:26 +0000
Message-ID: <599141.patch.d5829a33decc@nixpkgs.nixlore.dev>
In-Reply-To: <599141@nixpkgs.nixlore.dev>
References: <599141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599141/commits/d5829a33deccb860fabee5a3ca95902c27aeab43
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..7b1ec0131b49 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -686,6 +686,10 @@ let
       pkgs.which
       pkgs.cmake
     ];
+    cvxoptdes = with pkgs; [
+      cmake
+      which
+    ];
     data_table = [ pkgs.pkg-config ];
     datasusr = with pkgs; [
       cargo
