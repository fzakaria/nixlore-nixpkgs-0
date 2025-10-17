From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Fri, 17 Oct 2025 16:41:41 +0000
Message-ID: <452978.patch.c63c673e9988@nixpkgs.nixlore.dev>
In-Reply-To: <452978@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978/commits/c63c673e99884ca71bfb5532087bf092fc641463
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/steel-language-server/package.nix      | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/st/steel-language-server/package.nix

diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
new file mode 100644
index 000000000000..a00a1467e78e
--- /dev/null
+++ b/pkgs/by-name/st/steel-language-server/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  makeBinaryWrapper,
+  steel,
+}:
+rustPlatform.buildRustPackage {
+  pname = "steel-language-server";
+
+  inherit (steel)
+    version
+    src
+    cargoHash
+    postPatch
+    ;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    rustPlatform.bindgenHook
+  ];
+
+  cargoBuildFlags = [
+    "--package"
+    "steel-language-server"
+  ];
+
+  doCheck = false;
+
+  postFixup = ''
+    wrapProgram $out/bin/steel-language-server --set-default STEEL_HOME "${steel}/lib/steel"
+  '';
+
+  meta = steel.meta // {
+    description = "Steel language server";
+    maintainers = steel.meta.maintainers ++ [ lib.maintainers.higherorderlogic ];
+    mainProgram = "steel-language-server";
+  };
+}
