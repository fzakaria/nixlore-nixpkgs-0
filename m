From: "Albert Bogusz" <albert@bogusz.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tix: Install runtime files for stub generation
Date: Fri, 04 Dec 2026 13:46:15 +0000
Message-ID: <597507.patch.e49531fddf7b@nixpkgs.nixlore.dev>
In-Reply-To: <597507@nixpkgs.nixlore.dev>
References: <597507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597507/commits/e49531fddf7b95fe8c3a4112a57845aa48b1948d
X-GitHub-Login: albertbogusz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tix/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ti/tix/package.nix b/pkgs/by-name/ti/tix/package.nix
index 2ac5bc95cf7a..b6f058136ea8 100644
--- a/pkgs/by-name/ti/tix/package.nix
+++ b/pkgs/by-name/ti/tix/package.nix
@@ -26,6 +26,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=formatting_returns_edits"
   ];
 
+  postInstall = ''
+    install -Dm644 ${finalAttrs.src}/stubs/lib.tix $out/share/tix/lib.tix
+    install -Dm644 ${finalAttrs.src}/nix/generate-stubs-runtime.nix $out/share/tix/generate-stubs-runtime.nix
+    install -Dm644 ${finalAttrs.src}/tools/extract-options.nix $out/share/tix/extract-options.nix
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
