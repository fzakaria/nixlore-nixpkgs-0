From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openssh: simplify urlFor
Date: Thu, 09 Oct 2025 06:53:52 +0000
Message-ID: <450199.patch.02f2e3e5a39d@nixpkgs.nixlore.dev>
In-Reply-To: <450199@nixpkgs.nixlore.dev>
References: <450199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450199/commits/02f2e3e5a39d0db838b1c98cf62066d87ae81453
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 10.0p2 version special case was just for that one version;
it's more legible to do it this way.
---
 pkgs/tools/networking/openssh/default.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 794b7cd9e673..0e78389a5f9a 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -9,18 +9,7 @@ let
   common = opts: callPackage (import ./common.nix opts) { };
 
   # Gets the correct OpenSSH URL for a given version.
-  urlFor =
-    version:
-    let
-      urlVersion =
-        {
-          # 10.0p1 was accidentally released as 10.0p2:
-          # https://www.openwall.com/lists/oss-security/2025/04/09/6
-          "10.0p2" = "10.0p1";
-        }
-        .${version} or version;
-    in
-    "mirror://openbsd/OpenSSH/portable/openssh-${urlVersion}.tar.gz";
+  urlFor = urlVersion: "mirror://openbsd/OpenSSH/portable/openssh-${urlVersion}.tar.gz";
 in
 {
   openssh = common rec {
