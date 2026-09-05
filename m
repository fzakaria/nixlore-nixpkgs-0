From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: disable stripped release debug info
Date: Sat, 05 Sep 2026 02:05:09 +0000
Message-ID: <560080.patch.3cc6a4b68df1@nixpkgs.nixlore.dev>
In-Reply-To: <560080@nixpkgs.nixlore.dev>
References: <560080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560080/commits/3cc6a4b68df1c28a223aed16ccdd7493cc81984b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gram/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
index e9923052fe87..5821ab530e9b 100644
--- a/pkgs/by-name/gr/gram/package.nix
+++ b/pkgs/by-name/gr/gram/package.nix
@@ -97,6 +97,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals buildExtensionCli [ "--package=extension_cli" ];
 
   env = {
+    # Installed binaries are stripped during fixup, so delete.
+    CARGO_PROFILE_RELEASE_DEBUG = "false";
+
     ALLOW_MISSING_LICENSES = true;
     OPENSSL_NO_VENDOR = true;
     LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
