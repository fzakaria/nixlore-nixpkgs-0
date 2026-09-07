From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mullvad-vpn: expose electron
Date: Mon, 07 Sep 2026 16:41:47 +0000
Message-ID: <560945.patch.e41822a9b67e@nixpkgs.nixlore.dev>
In-Reply-To: <560945@nixpkgs.nixlore.dev>
References: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945/commits/e41822a9b67e5457c525780b1e9ed88b6a643821
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-vpn/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 8b8c919425b9..bb3aecf90401 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -112,7 +112,10 @@ buildNpmPackage (finalAttrs: {
     terminal = false;
   });
 
-  passthru.hasMullvadGUI = true;
+  passthru = {
+    inherit electron;
+    hasMullvadGUI = true;
+  };
 
   meta = {
     homepage = "https://mullvad.net/";
