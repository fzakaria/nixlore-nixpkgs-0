From: "taktojakuba" <112001303+taktojakuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tincan: init at 0.3.3
Date: Wed, 07 Oct 2026 16:08:19 +0000
Message-ID: <571391.patch.a998efa7ae61@nixpkgs.nixlore.dev>
In-Reply-To: <571391@nixpkgs.nixlore.dev>
References: <571391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571391/commits/a998efa7ae61131e2bd799c9e8b73a1978b459c9
X-GitHub-Login: taktojakuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tincan/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ti/tincan/package.nix

diff --git a/pkgs/by-name/ti/tincan/package.nix b/pkgs/by-name/ti/tincan/package.nix
new file mode 100644
index 000000000000..21f712bdb2f6
--- /dev/null
+++ b/pkgs/by-name/ti/tincan/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  opus,
+  alsa-lib,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "tincan";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "bilalyazicioglu";
+    repo = "tincan-cli";
+    tag = "v0.3.3";
+    hash = "sha256-Jp8HpNXLxeeVD4940Dtt+jlcvAKV4TUbbaDl9gX1v2M=";
+  };
+
+  cargoHash = "sha256-tbC3wdeGaguIXKwMCw5vRmQWoFEf4LHFOyWglu/egbc=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ opus ] ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Serverless peer-to-peer voice and text chat for your terminal";
+    homepage = "https://github.com/bilalyazicioglu/tincan-cli";
+    changelog = "https://github.com/bilalyazicioglu/tincan-cli/releases/tag/v0.3.3";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taktojakuba ];
+    mainProgram = "tincan";
+  };
+}
