From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rapidxlsx: fix build
Date: Tue, 08 Dec 2026 10:38:13 +0000
Message-ID: <599165.patch.e9b0c55dde54@nixpkgs.nixlore.dev>
In-Reply-To: <599165@nixpkgs.nixlore.dev>
References: <599165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599165/commits/e9b0c55dde54ae80ce09d708e10ca3796e443a65
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..020d5595e42f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -952,6 +952,10 @@ let
     rGEDI = [ pkgs.gsl ]; # for gsl-config
     rJava = [ pkgs.stripJavaArchivesHook ];
     ragg = [ pkgs.pkg-config ];
+    rapidxlsx = with pkgs; [
+      cargo
+      rustc
+    ];
     rapport = [ pkgs.which ];
     rapportools = [ pkgs.which ];
     ratioOfQsprays = [ pkgs.pkg-config ];
