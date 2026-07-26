From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcpg: modernize
Date: Sun, 26 Jul 2026 21:00:26 +0000
Message-ID: <546061.patch.287356ffe66f@nixpkgs.nixlore.dev>
In-Reply-To: <546061@nixpkgs.nixlore.dev>
References: <546061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546061/commits/287356ffe66f14ec0864c61fff38057e3e7d4fa2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wc/wcpg/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wc/wcpg/package.nix b/pkgs/by-name/wc/wcpg/package.nix
index bd7beced1f2e..35f5c2face3b 100644
--- a/pkgs/by-name/wc/wcpg/package.nix
+++ b/pkgs/by-name/wc/wcpg/package.nix
@@ -15,11 +15,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "wcpg";
   version = "0.9";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "fixif";
     repo = "wcpg";
-    rev = finalAttrs.version;
-    sha256 = "sha256-uA/ENjf4urEO+lqebkp/k54199o2434FYgPSmYCG4UA=";
+    tag = finalAttrs.version;
+    hash = "sha256-uA/ENjf4urEO+lqebkp/k54199o2434FYgPSmYCG4UA=";
   };
 
   nativeBuildInputs = [
