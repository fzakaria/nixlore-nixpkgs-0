From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <647437+gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librice: fix build due to not building internal `rice-proto` library
Date: Sat, 14 Nov 2026 15:52:53 +0000
Message-ID: <588246.patch.b5fd1c557eea@nixpkgs.nixlore.dev>
In-Reply-To: <588246@nixpkgs.nixlore.dev>
References: <588246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588246/commits/b5fd1c557eea7ce831f3f0be230d4a0de9ae3162
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librice/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/librice/package.nix b/pkgs/by-name/li/librice/package.nix
index a4028f2e0195..aadf4ab1730b 100644
--- a/pkgs/by-name/li/librice/package.nix
+++ b/pkgs/by-name/li/librice/package.nix
@@ -29,6 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
+  env = {
+    # Always build the bundled
+    # rice-proto C library, which is not packaged in nixpkgs.
+    SYSTEM_DEPS_RICE_PROTO_BUILD_INTERNAL = "always";
+  };
+
   buildInputs = [
     openssl
   ];
