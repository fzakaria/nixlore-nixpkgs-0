From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-session: add patch to properly update existing environment variables' values
Date: Mon, 19 Jan 2026 12:39:19 +0000
Message-ID: <481624.patch.d96b42b70a1b@nixpkgs.nixlore.dev>
In-Reply-To: <481624@nixpkgs.nixlore.dev>
References: <481624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481624/commits/d96b42b70a1b12bf678ff8b6bb05762bf46c95dd
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-session/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index 79ab5c4c3851..1060f929fe6f 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   bash,
   rustPlatform,
   just,
@@ -24,6 +25,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-wFh9AYQRZB9qK0vCrhW9Zk61Yg+VY3VPAqJRD47NbK4=";
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pop-os/cosmic-session/commit/de27085e4908ed48f34d7d6b4f24edbae5e2d113.patch";
+      hash = "sha256-kxV0B7DFU/7OTouZkws6ODnTY4mjOrPSqn5jlpgB4xk=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace data/start-cosmic \
       --replace-fail '/usr/bin/cosmic-session' "${placeholder "out"}/bin/cosmic-session" \
