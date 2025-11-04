From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] redisjson: init at 2.8.16
Date: Tue, 04 Nov 2025 23:03:23 +0000
Message-ID: <458646.patch.1cdd53a6fc9e@nixpkgs.nixlore.dev>
In-Reply-To: <458646@nixpkgs.nixlore.dev>
References: <458646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458646/commits/1cdd53a6fc9ea7ba3ea854b928be915f0b05ff1f
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redisjson/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/re/redisjson/package.nix

diff --git a/pkgs/by-name/re/redisjson/package.nix b/pkgs/by-name/re/redisjson/package.nix
new file mode 100644
index 000000000000..84a3e2341404
--- /dev/null
+++ b/pkgs/by-name/re/redisjson/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchgit,
+  fetchpatch2,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "redisjson";
+  version = "2.8.16";
+
+  src = fetchgit {
+    url = "https://github.com/RedisJSON/RedisJSON";
+    fetchSubmodules = true;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-LDP4MztuhJvRJ6jm2ciGb5MRZy0IKXVFfyouDMoyQmo=";
+  };
+
+  cargoHash = "sha256-qmEi3MHW2uxENN41+cnho9rX6A2CSewQiceuLfGDk3c=";
+
+  cargoPatches = [
+    (fetchpatch2 {
+      name = "Make rustflags an array";
+      url = "https://github.com/RedisJSON/RedisJSON/commit/48d0d9d490d3272d376a0a5690e3ab7e17db70b1.patch?full_index=1";
+      hash = "sha256-aw5ynoabJk5RZrQoXtkpUU0x5OOHIoTZ5otzyUYoE2k=";
+    })
+  ];
+
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    homepage = finalAttrs.src.url;
+    description = "JSON data type for Redis ";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.unix;
+    changelog = "${finalAttrs.src.url}/releases/tag/v${finalAttrs.version}";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+  };
+})
