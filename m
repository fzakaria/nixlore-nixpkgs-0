From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.connectivity: fix build
Date: Tue, 08 Dec 2026 09:43:55 +0000
Message-ID: <599148.patch.f53483eda71e@nixpkgs.nixlore.dev>
In-Reply-To: <599148@nixpkgs.nixlore.dev>
References: <599148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599148/commits/f53483eda71e475ebcbcb27abea5e09292f1f5e5
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..c9d2af498618 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -681,6 +681,10 @@ let
     clustermq = [ pkgs.pkg-config ];
     coga = [ pkgs.gsl ]; # for gsl-config
     coinclp = [ pkgs.pkg-config ];
+    connectivity = with pkgs; [
+      cargo
+      rustc
+    ];
     cpp11bigwig = [ pkgs.curl ]; # for curl-config
     crc32c = [
       pkgs.which
