From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] soapyuhd: fix cmake 4 compatibility
Date: Sun, 05 Oct 2025 21:47:30 +0000
Message-ID: <448959.patch.b2eeb6bab796@nixpkgs.nixlore.dev>
In-Reply-To: <448959@nixpkgs.nixlore.dev>
References: <448959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448959/commits/b2eeb6bab79606982d641c1f0375b5a7fc87186c
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyuhd/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soapyuhd/package.nix b/pkgs/by-name/so/soapyuhd/package.nix
index fba5ed77970d..444707bf320a 100644
--- a/pkgs/by-name/so/soapyuhd/package.nix
+++ b/pkgs/by-name/so/soapyuhd/package.nix
@@ -11,13 +11,14 @@
 
 stdenv.mkDerivation {
   pname = "soapyuhd";
-  version = "0.4.1-unstable-2025-02-13";
+  version = "0.4.1-unstable-2025-10-05";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyUHD";
-    rev = "6b521393cc45c66770f3d4bc69eac7dda982174c";
-    sha256 = "qg0mbw3S973cnok6tVx7Y38ijOQcJdHtPLi889uo7tI=";
+    # version that supports cmake 4
+    rev = "cf78b9ca3bddfc9263d2acb7e8afcb0036938163";
+    hash = "sha256-/hJ78dUL477gX3c2kV8kUknIk01PUf+ie1Gl7Ujq1Ac=";
   };
 
   nativeBuildInputs = [
