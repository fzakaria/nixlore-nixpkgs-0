From: "Lyna" <git@blooym.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] porxie: init at 0.1.0
Date: Sun, 12 Apr 2026 16:32:40 +0000
Message-ID: <509305.patch.8682852a4d93@nixpkgs.nixlore.dev>
In-Reply-To: <509305@nixpkgs.nixlore.dev>
References: <509305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509305/commits/8682852a4d931f83e433bb7af2401e553a8e7277
X-GitHub-Login: Blooym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/porxie/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/po/porxie/package.nix

diff --git a/pkgs/by-name/po/porxie/package.nix b/pkgs/by-name/po/porxie/package.nix
new file mode 100644
index 000000000000..33c6265bf340
--- /dev/null
+++ b/pkgs/by-name/po/porxie/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromCodeberg,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "porxie";
+  version = "0.1.0";
+
+  src = fetchFromCodeberg {
+    owner = "Blooym";
+    repo = "porxie";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-TxN9BA/o9BI9yF7k3wpJae78hIcCAhB/ggXVQlt4oP0=";
+  };
+  cargoHash = "sha256-a0Ps8SvheQoX+Ai8EYgEpyTFwNvB7E3J6MfGiyEvMzM=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Porxie, an ATProto blob proxy for secure content delivery";
+    homepage = "https://codeberg.org/Blooym/porxie";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ blooym ];
+    mainProgram = "porxie";
+    platforms = lib.platforms.unix;
+  };
+})
