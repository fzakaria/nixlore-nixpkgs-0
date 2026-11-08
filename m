From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] osmo-hlr: 1.9.4 -> 1.9.5
Date: Sun, 08 Nov 2026 14:43:58 +0000
Message-ID: <584964.patch.857620c6b6c2@nixpkgs.nixlore.dev>
In-Reply-To: <584964@nixpkgs.nixlore.dev>
References: <584964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584964/commits/857620c6b6c29d80c505519b6d16fa395faca44b
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmo-hlr/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmo-hlr/package.nix b/pkgs/by-name/os/osmo-hlr/package.nix
index 33e89287ada4..6e3f70cecc5a 100644
--- a/pkgs/by-name/os/osmo-hlr/package.nix
+++ b/pkgs/by-name/os/osmo-hlr/package.nix
@@ -11,19 +11,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osmo-hlr";
-  version = "1.9.4";
+  version = "1.9.5";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "osmo-hlr";
     rev = finalAttrs.version;
-    hash = "sha256-04RtspubktD4qAXVuimxyJNQcpogPjj1RPx8vIB0Auk=";
+    hash = "sha256-rpQE/UqUvZU2HztGxTEYSKSGq8jyYyQz1kHK0Yj0EzA=";
   };
 
   postPatch = ''
     echo "${finalAttrs.version}" > .tarball-version
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
