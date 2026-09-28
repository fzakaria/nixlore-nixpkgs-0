From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tincan-cli: init at 0.3.2
Date: Mon, 28 Sep 2026 08:40:09 +0000
Message-ID: <567779.patch.60fe2dd719f3@nixpkgs.nixlore.dev>
In-Reply-To: <567779@nixpkgs.nixlore.dev>
References: <567779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567779/commits/60fe2dd719f30ad2dfaeaedbe2f83e9b5a2f7769
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ti/tincan-cli/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ti/tincan-cli/package.nix

diff --git a/pkgs/by-name/ti/tincan-cli/package.nix b/pkgs/by-name/ti/tincan-cli/package.nix
new file mode 100644
index 000000000000..9afedf70ef97
--- /dev/null
+++ b/pkgs/by-name/ti/tincan-cli/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  libopus,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tincan-cli";
+  version = "0.3.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bilalyazicioglu";
+    repo = "tincan-cli";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-E207+D9e7Fdj5juIEg3HxFS6XBHPvbyRGj4bO+eS1J4=";
+  };
+
+  cargoHash = "sha256-Yqtl+xqNcajegf9PnQckD2f3XLsYqS7qsx5ZQu1E4KM=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libopus
+  ];
+
+  meta = {
+    description = "Serverless peer-to-peer voice and text chat for your terminal";
+    mainProgram = "tincan";
+    homepage = "https://github.com/bilalyazicioglu/tincan-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+  };
+})
