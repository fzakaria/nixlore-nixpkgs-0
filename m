From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-to-ntfy: fix build with system aws-lc
Date: Tue, 10 Nov 2026 18:23:53 +0000
Message-ID: <586314.patch.bde48c91d0fd@nixpkgs.nixlore.dev>
In-Reply-To: <586314@nixpkgs.nixlore.dev>
References: <586314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586314/commits/bde48c91d0fd078dea31a86284a28356ee02b01a
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-to-ntfy/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gr/grafana-to-ntfy/package.nix b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
index 63135ddb6de2..0d2eab20940d 100644
--- a/pkgs/by-name/gr/grafana-to-ntfy/package.nix
+++ b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
@@ -1,6 +1,8 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
+  pkg-config,
   rustPlatform,
   nixosTests,
   nix-update-script,
@@ -19,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-UFZ8vLlIzQLmNWbap22l5KBh4DwGDiPPz35iFNhnoUc=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   # No unit tests; all testing is NixOS VM-based integration tests
   doCheck = false;
 
