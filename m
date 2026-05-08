From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anda: init at 0.5.4
Date: Fri, 08 May 2026 22:56:33 +0000
Message-ID: <518213.patch.3dabcae4c36b@nixpkgs.nixlore.dev>
In-Reply-To: <518213@nixpkgs.nixlore.dev>
References: <518213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518213/commits/3dabcae4c36bc10eecf4a30b4240808ab5a03122
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anda/package.nix | 46 ++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/an/anda/package.nix

diff --git a/pkgs/by-name/an/anda/package.nix b/pkgs/by-name/an/anda/package.nix
new file mode 100644
index 000000000000..e91fa0e1f19a
--- /dev/null
+++ b/pkgs/by-name/an/anda/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  openssl,
+  zlib,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "anda";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "FyraLabs";
+    repo = "anda";
+    tag = finalAttrs.version;
+    hash = "sha256-z+oYerTP0xJ4QuHtB7uH2nTVEqFsGb2FTpk2wNpMZKU=";
+  };
+
+  cargoHash = "sha256-uoDAfsHIAJsgcMljDqCHwaHvfVZYok2GsuG8y7N0NAg=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A modern Build/CI System";
+    homepage = "https://github.com/FyraLabs/anda";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ isabelroses ];
+    mainProgram = "anda";
+  };
+})
