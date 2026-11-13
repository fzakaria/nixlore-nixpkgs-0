From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] betaflight-configurator: run vite tests
Date: Fri, 13 Nov 2026 02:06:48 +0000
Message-ID: <587469.patch.962c618dcad3@nixpkgs.nixlore.dev>
In-Reply-To: <587469@nixpkgs.nixlore.dev>
References: <587469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587469/commits/962c618dcad3110800893490a63f3c32fa33f2d6
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betaflight-configurator/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
index 3fe8c5e2c8d9..f9dfbe2ed882 100644
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ b/pkgs/by-name/be/betaflight-configurator/package.nix
@@ -55,6 +55,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'child.execSync("git rev-parse --short HEAD").toString().trim()' '"${finalAttrs.src.rev}"'
   '';
 
+  checkPhase = ''
+    runHook preCheck
+    # Some tests can take a while to run on resource-constrained machines
+    npx vitest run --testTimeout=30000
+    runHook postCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
