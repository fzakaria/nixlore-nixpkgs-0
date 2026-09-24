From: "Travis Huffman" <huffmantravis57@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] durdraw: init at 0.30.1
Date: Thu, 24 Sep 2026 00:32:09 +0000
Message-ID: <566366.patch.29d49faeb20a@nixpkgs.nixlore.dev>
In-Reply-To: <566366@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366/commits/29d49faeb20a671bda1643c25d04b424e784123f
X-GitHub-Login: tahuffman1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/du/durdraw/package.nix | 75 +++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/du/durdraw/package.nix

diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
new file mode 100644
index 000000000000..8e6dc24fe239
--- /dev/null
+++ b/pkgs/by-name/du/durdraw/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  installShellFiles,
+  ansilove,
+  fastfetch,
+  tzdata,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "durdraw";
+  version = "0.30.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "durdraw";
+    repo = "durdraw";
+    tag = version;
+    hash = "sha256-kiSqjULJqpz4mGTXfvM0R4N/YNvnG8OPz83QJMqKSXQ=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dependencies = with python3Packages; [ pillow ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      ansilove
+      fastfetch
+    ])
+  ];
+
+  postInstall = ''
+    installManPage durdraw.1 durfetch.1 durview.1
+    install -Dm644 durdraw.desktop -t $out/share/applications
+    install -Dm644 durdraw.png -t $out/share/pixmaps
+    install -Dm644 durdraw.ini -t $out/share/doc/durdraw
+  '';
+
+  preCheck = ''
+    # test_log_timestamp_timezone_local needs zoneinfo for America/Boise
+    export TZDIR=${tzdata}/share/zoneinfo
+  '';
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # TZ=America/Boise is not picked up in the darwin sandbox and falls back to UTC
+    "test_log_timestamp_timezone_local"
+  ];
+
+  pythonImportsCheck = [ "durdraw" ];
+
+  meta = {
+    description = "ASCII, Unicode and ANSI art editor";
+    longDescription = ''
+      Terminal-based ASCII, ANSI and Unicode art editor for Unix-like systems.
+      Supports frame-based animation, custom themes, 256-color and 16-color
+      modes, terminal mouse input, IRC color export, Unicode and Code Page 437
+      block characters, and PNG/GIF export via ansilove.
+    '';
+    homepage = "https://durdraw.org";
+    changelog = "https://github.com/durdraw/durdraw/releases/tag/${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ tahuffman1s ];
+    mainProgram = "durdraw";
+    platforms = lib.platforms.unix;
+  };
+}
