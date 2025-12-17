From: "Denperidge" <cat@denperidge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] way-edges: init at 0.11.1
Date: Wed, 17 Dec 2025 15:56:36 +0000
Message-ID: <471705.patch.06de57de0481@nixpkgs.nixlore.dev>
In-Reply-To: <471705@nixpkgs.nixlore.dev>
References: <471705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471705/commits/06de57de0481b77df3950b78ac7bc1558ea4bc23
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/way-edges/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/wa/way-edges/package.nix

diff --git a/pkgs/by-name/wa/way-edges/package.nix b/pkgs/by-name/wa/way-edges/package.nix
new file mode 100644
index 000000000000..9b587e5c5cd4
--- /dev/null
+++ b/pkgs/by-name/wa/way-edges/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  libxkbcommon,
+  libpulseaudio,
+  cairo,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "way-edges";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "way-edges";
+    repo = "way-edges";
+    tag = finalAttrs.version;
+    hash = "sha256-1P4iOsoQolxfVGZEe+x0DvcDwB5bdBqR0OsfL+y3qQM=";
+  };
+  cargoHash = "sha256-RSCBQUZp6mxZcwsvr6OwQeXa5CmEhN8QUezv0By5j/s=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    cairo
+    libxkbcommon
+    libpulseaudio
+  ];
+
+  RUSTFLAGS = [
+    "--cfg tokio_unstable"
+    "--cfg tokio_uring"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland client focusing on widgets hidden in your screen edge";
+    homepage = "https://github.com/way-edges/way-edges";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ denperidge ];
+    mainProgram = "way-edges";
+    platforms = lib.platforms.linux;
+  };
+})
