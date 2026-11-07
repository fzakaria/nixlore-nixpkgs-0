From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pocket-libre: init at 1.2.0
Date: Sat, 07 Nov 2026 10:19:34 +0000
Message-ID: <584367.patch.616fff8609a6@nixpkgs.nixlore.dev>
In-Reply-To: <584367@nixpkgs.nixlore.dev>
References: <584367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584367/commits/616fff8609a63e1906d3909bc88d2f6fad79eed0
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-libre/package.nix | 57 ++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/po/pocket-libre/package.nix

diff --git a/pkgs/by-name/po/pocket-libre/package.nix b/pkgs/by-name/po/pocket-libre/package.nix
new file mode 100644
index 000000000000..b49f3cd3e76f
--- /dev/null
+++ b/pkgs/by-name/po/pocket-libre/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  bluez,
+  iw,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pocket-libre";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "shahcolate";
+    repo = "pocket-libre";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j/172DS91CxX4wnRwnim8VyDRfONg7R/EtSXw2kvpFc=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      anthropic
+      bleak
+      click
+      openai-whisper
+      rich
+      fastapi
+    ]
+    ++ python3Packages.fastapi.optional-dependencies.standard;
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [
+      bluez
+      iw
+    ]}"
+  ];
+
+  meta = {
+    description = "Replace vendor app for Pocket AI voice recorder over BLE/WiFi";
+    homepage = "https://github.com/shahcolate/pocket-libre";
+    changelog = "https://github.com/shahcolate/pocket-libre/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cimm ];
+    mainProgram = "pocket-libre";
+    platforms = lib.platforms.linux;
+  };
+})
