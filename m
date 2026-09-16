From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] sessiond-hooks: init at 0.1.0
Date: Wed, 16 Sep 2026 23:00:14 +0000
Message-ID: <564045.patch.cdb86f5c1ed1@nixpkgs.nixlore.dev>
In-Reply-To: <564045@nixpkgs.nixlore.dev>
References: <564045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564045/commits/cdb86f5c1ed1e1eccaba1263c7f5f1d42bd11365
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessiond-hooks/package.nix | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/se/sessiond-hooks/package.nix

diff --git a/pkgs/by-name/se/sessiond-hooks/package.nix b/pkgs/by-name/se/sessiond-hooks/package.nix
new file mode 100644
index 000000000000..cdecb6f1ede8
--- /dev/null
+++ b/pkgs/by-name/se/sessiond-hooks/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchgit,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "sessiond-hooks";
+  version = "0.1.0";
+
+  cargoHash = "sha256-XD2g3nkV4iz9ZQlb0+0YDuJl+8XdMOdwbMcCnCjKGT8=";
+
+  src = fetchgit {
+    url = "https://tangled.org/did:plc:ujej26vte653yzllxk3q2dtf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zVEHxDNjF0xRydp2Y+oqM6O5KqM4zZTv0IqlHGXCgsA=";
+  };
+
+  meta = {
+    description = "Launch and supervise per-user session hooks with sessiond";
+    homepage = "https://tangled.org/did:plc:ujej26vte653yzllxk3q2dtf";
+    license = lib.licenses.gpl3Only;
+    maintainers = builtins.attrValues { inherit (lib.maintainers) r0chd; };
+    platforms = lib.platforms.linux;
+    mainProgram = "sessiond-hooks";
+  };
+})
