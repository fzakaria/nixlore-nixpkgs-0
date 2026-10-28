From: "Pravin Paratey" <pravin@paratey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uketuner: init at 0.2.0
Date: Wed, 28 Oct 2026 22:35:24 +0000
Message-ID: <580262.patch.9e5966ada3bb@nixpkgs.nixlore.dev>
In-Reply-To: <580262@nixpkgs.nixlore.dev>
References: <580262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580262/commits/9e5966ada3bb0c755d64b88b19550827d8ec3e50
X-GitHub-Login: pravin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/uk/uketuner/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/uk/uketuner/package.nix

diff --git a/pkgs/by-name/uk/uketuner/package.nix b/pkgs/by-name/uk/uketuner/package.nix
new file mode 100644
index 000000000000..562f9ecb7e5a
--- /dev/null
+++ b/pkgs/by-name/uk/uketuner/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uketuner";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pravin";
+    repo = "Ukulele-Tuner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MWiK0AV7Gv6uYo3ZLuXg8ic+LX6mivK/FGyWzp97kG8=";
+  };
+
+  cargoHash = "sha256-AF4+NRBSzj96aMFhyi5H1QffA8IvwFWYkNGCaA5UAwU=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+
+  meta = {
+    description = "Console utility to tune your ukulele";
+    homepage = "https://github.com/pravin/Ukulele-Tuner";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pravin ];
+    mainProgram = "uketuner";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
