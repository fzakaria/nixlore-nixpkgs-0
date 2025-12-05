From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] virtiofsd: Add versionCheckHook
Date: Fri, 05 Dec 2025 14:19:23 +0000
Message-ID: <468117.patch.54bf2b79d767@nixpkgs.nixlore.dev>
In-Reply-To: <468117@nixpkgs.nixlore.dev>
References: <468117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468117/commits/54bf2b79d76702ac4cf64abfe10cbee0d3cb3908
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virtiofsd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vi/virtiofsd/package.nix b/pkgs/by-name/vi/virtiofsd/package.nix
index 37421a78941e..c3bac4266928 100644
--- a/pkgs/by-name/vi/virtiofsd/package.nix
+++ b/pkgs/by-name/vi/virtiofsd/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitLab,
   libcap_ng,
   libseccomp,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -38,6 +39,11 @@ rustPlatform.buildRustPackage rec {
     install -Dm644 50-virtiofsd.json "$out/share/qemu/vhost-user/50-virtiofsd.json"
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = with lib; {
     homepage = "https://gitlab.com/virtio-fs/virtiofsd";
     description = "vhost-user virtio-fs device backend written in Rust";
