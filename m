From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myx: init at 0.4.0
Date: Fri, 21 Aug 2026 14:00:07 +0000
Message-ID: <555072.patch.14f002072dff@nixpkgs.nixlore.dev>
In-Reply-To: <555072@nixpkgs.nixlore.dev>
References: <555072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555072/commits/14f002072dff086ac4930b3733bd5ae1b5387a3f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myx/package.nix | 47 +++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/my/myx/package.nix

diff --git a/pkgs/by-name/my/myx/package.nix b/pkgs/by-name/my/myx/package.nix
new file mode 100644
index 000000000000..1c552188e305
--- /dev/null
+++ b/pkgs/by-name/my/myx/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  stdenv,
+  alsa-lib,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "myx";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "HaseebKhalid1507";
+    repo = "Myx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-72Q0AkUT8ms0+zbtVEBjqnku7njUAzVk/Y/d2AyQVeQ=";
+  };
+
+  cargoHash = "sha256-aNDKxvz918mwLteGpgQR7cpXs3VK12OHrfm4Q/jT+1s=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    openssl
+  ];
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lean, beautiful terminal Spotify player";
+    homepage = "https://github.com/HaseebKhalid1507/Myx";
+    changelog = "https://github.com/HaseebKhalid1507/Myx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "myx";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ miniharinn ];
+  };
+})
