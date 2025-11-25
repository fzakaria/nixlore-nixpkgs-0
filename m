From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libssc: enable strictDeps
Date: Tue, 25 Nov 2025 18:36:02 +0000
Message-ID: <465017.patch.bbfc27a2bfc7@nixpkgs.nixlore.dev>
In-Reply-To: <465017@nixpkgs.nixlore.dev>
References: <465017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465017/commits/bbfc27a2bfc7e530c4ae551f4577227f96cd7791
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meson needs both binaries:
- `protoc` (provided by `protobuf`)
- `protoc-c` (provided by `protobufc`)
---
 pkgs/by-name/li/libssc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libssc/package.nix b/pkgs/by-name/li/libssc/package.nix
index dfe6705101ba..fd6862d18941 100644
--- a/pkgs/by-name/li/libssc/package.nix
+++ b/pkgs/by-name/li/libssc/package.nix
@@ -34,11 +34,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     protobuf
+    protobufc
     pkg-config
     meson
     ninja
   ];
 
+  strictDeps = true;
+
   meta = {
     description = "Library for exposing Qualcomm Sensor Core sensors to Linux";
     homepage = "https://codeberg.org/DylanVanAssche/libssc";
