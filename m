From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] malt: 1.2.6 -> 1.4.1
Date: Mon, 27 Oct 2025 17:42:17 +0000
Message-ID: <456259.patch.94efa73d58b9@nixpkgs.nixlore.dev>
In-Reply-To: <456259@nixpkgs.nixlore.dev>
References: <456259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456259/commits/94efa73d58b9f116a7c12102e7c75e72d65c8a04
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/malt/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/malt/package.nix b/pkgs/by-name/ma/malt/package.nix
index f7919e15673a..c5046ead52c0 100644
--- a/pkgs/by-name/ma/malt/package.nix
+++ b/pkgs/by-name/ma/malt/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "malt";
-  version = "1.2.6";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "memtt";
     repo = "malt";
     rev = "v${version}";
-    sha256 = "sha256-Hq6XDxcjH5ronprnV1CwumGqBg9RXYpJ+WANqoBA2/c=";
+    sha256 = "sha256-4lCAEk/b8APuOo+x/kGSTg7vFSBZf/VBuSMDM7o5sts=";
   };
 
   postPatch = ''
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
       src/integration/malt-{webview,passwd}.sh.in
   '';
 
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_JEMALLOC" false)
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libelf
@@ -36,7 +40,7 @@ stdenv.mkDerivation rec {
     description = "Memory tool to find where you allocate your memory";
     homepage = "https://github.com/memtt/malt";
     license = licenses.cecill-c;
-    maintainers = [ ];
+    maintainers = with maintainers; [ skohtv ];
     platforms = platforms.linux;
   };
 }
