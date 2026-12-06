From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rift-borders: init at 0.3.1
Date: Sun, 06 Dec 2026 05:43:47 +0000
Message-ID: <598212.patch.0294d654a182@nixpkgs.nixlore.dev>
In-Reply-To: <598212@nixpkgs.nixlore.dev>
References: <598212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598212/commits/0294d654a1827f5977e8212de07e72a3e2a5056e
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rift-borders/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ri/rift-borders/package.nix

diff --git a/pkgs/by-name/ri/rift-borders/package.nix b/pkgs/by-name/ri/rift-borders/package.nix
new file mode 100644
index 000000000000..1b06766fb0d9
--- /dev/null
+++ b/pkgs/by-name/ri/rift-borders/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rift-borders";
+  version = "0.3.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "acsandmann";
+    repo = "riftborders";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yucNQnfvfw7W2/ZoSgLjOBDuRlnZy7zAqMInhfCmVD0=";
+  };
+
+  cargoHash = "sha256-DaCR2s1BnX+oWhX5cOHCFlwezREYMFMNBYD48mp17No=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Colored window borders to user windows on macOS";
+    homepage = "https://github.com/acsandmann/riftborders";
+    changelog = "https://github.com/acsandmann/riftborders/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+    mainProgram = "rift-borders";
+    platforms = lib.platforms.darwin;
+  };
+})
