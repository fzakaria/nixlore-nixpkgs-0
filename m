From: "KeksNino" <KeksNino@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] samrewritten: install desktop file
Date: Tue, 28 Jul 2026 18:13:30 +0000
Message-ID: <546776.patch.f5cb59d9272e@nixpkgs.nixlore.dev>
In-Reply-To: <546776@nixpkgs.nixlore.dev>
References: <546776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546776/commits/f5cb59d9272ed2a0dc8b21835df65dfa3c470f05
X-GitHub-Login: KeksNino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samrewritten/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
index 098467a8afb0..c10e9840d2e5 100644
--- a/pkgs/by-name/sa/samrewritten/package.nix
+++ b/pkgs/by-name/sa/samrewritten/package.nix
@@ -48,6 +48,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 assets/org.samrewritten.SamRewritten.gschema.xml \
       $out/share/glib-2.0/schemas/org.samrewritten.SamRewritten.gschema.xml
     glib-compile-schemas $out/share/glib-2.0/schemas
+    substituteInPlace package/samrewritten.desktop \
+      --replace-fail "/usr/bin/samrewritten" "samrewritten"
+    install -Dm644 package/samrewritten.desktop \
+      $out/share/applications/samrewritten.desktop
   '';
 
   env.PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
