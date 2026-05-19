From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btest: 0.6.2 -> 0.6.3
Date: Tue, 19 May 2026 18:09:13 +0000
Message-ID: <522018.patch.a18b66a60974@nixpkgs.nixlore.dev>
In-Reply-To: <522018@nixpkgs.nixlore.dev>
References: <522018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522018/commits/a18b66a60974362512dcabca558ca57ad152dc91
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btest/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bt/btest/package.nix b/pkgs/by-name/bt/btest/package.nix
index 48d73cd7f887..3dcead47475b 100644
--- a/pkgs/by-name/bt/btest/package.nix
+++ b/pkgs/by-name/bt/btest/package.nix
@@ -10,22 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "btest";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "manawenuz";
     repo = "btest-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ltePF8HX46FDbdyq30u19FNVpIwPxhOo8AgNvKRzKHE=";
+    hash = "sha256-bS70knj5xUMj0zCoKUJLJDXMPOErH+yoyISlhbyhFIU=";
   };
 
-  cargoHash = "sha256-8AO7eTzZMzvNWcls3VXP0kPun/D5gsA1ih0FOqZ57R0=";
-
-  postPatch = ''
-    # https://github.com/manawenuz/btest-rs/pull/1
-    substituteInPlace Cargo.toml \
-      --replace-fail "0.6.0" "${finalAttrs.version}"
-  '';
+  cargoHash = "sha256-ydHr+4yKCzWbznwF6oWjn8S0dTkJqbV01j4p3ksT+60=";
 
   nativeBuildInputs = [ pkg-config ];
 
