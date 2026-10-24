From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uu-grep: init at 0.2.0
Date: Sat, 24 Oct 2026 10:17:54 +0000
Message-ID: <578261.patch.526969d5640c@nixpkgs.nixlore.dev>
In-Reply-To: <578261@nixpkgs.nixlore.dev>
References: <578261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578261/commits/526969d5640c40ea68d7cb404095aba7a50f9fef
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uu-grep/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/uu/uu-grep/package.nix

diff --git a/pkgs/by-name/uu/uu-grep/package.nix b/pkgs/by-name/uu/uu-grep/package.nix
new file mode 100644
index 000000000000..89be0f69b28f
--- /dev/null
+++ b/pkgs/by-name/uu/uu-grep/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  oniguruma,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uu-grep";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "grep";
+    tag = finalAttrs.version;
+    hash = "sha256-mVdepwWeAAgbyeZdKwUVhIFJN1fVfx0iMzH0yDdZy8A=";
+  };
+
+  cargoHash = "sha256-yzdvdpesG8DhArCaiGvIvEd+oItDrSOMxioGmPcApxg=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ oniguruma ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/uutils/grep/releases/tag/${finalAttrs.src.tag}";
+    description = "Rewrite of grep in Rust";
+    homepage = "https://github.com/uutils/grep";
+    license = lib.licenses.mit;
+    mainProgram = "grep";
+    maintainers = with lib.maintainers; [ kyehn ];
+    platforms = lib.platforms.unix;
+  };
+})
