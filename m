From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gershwin-textedit: init at 4-unstable-2026-07-07
Date: Sat, 22 Aug 2026 07:07:01 +0000
Message-ID: <555307.patch.17b0d209fe9c@nixpkgs.nixlore.dev>
In-Reply-To: <555307@nixpkgs.nixlore.dev>
References: <555307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555307/commits/17b0d209fe9c59725644436335fa346589c3d574
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gershwin-textedit/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ge/gershwin-textedit/package.nix

diff --git a/pkgs/by-name/ge/gershwin-textedit/package.nix b/pkgs/by-name/ge/gershwin-textedit/package.nix
new file mode 100644
index 000000000000..4ee01426d9f0
--- /dev/null
+++ b/pkgs/by-name/ge/gershwin-textedit/package.nix
@@ -0,0 +1,40 @@
+{
+  clangStdenv,
+  fetchFromGitHub,
+  gnustep-back,
+  lib,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation {
+  strictDeps = true;
+  __structuredAttrs = true;
+  name = "gershwin-textedit";
+  version = "4-unstable-2026-07-07";
+
+  src = fetchFromGitHub {
+    owner = "gershwin-desktop";
+    repo = "gershwin-textedit";
+    rev = "f77e874b3bed709267885cdd24aeeb8711a407b0";
+    hash = "sha256-b4a/ywmwzXjmi4Y8RaDaPZlHXt5pa/4VqUw8Izt8N38=";
+  };
+
+  nativeBuildInputs = [
+    wrapGNUstepAppsHook
+  ];
+
+  buildInputs = [
+    gnustep-back
+  ];
+
+  meta = {
+    homepage = "https://github.com/gershwin-desktop/gershwin-textedit";
+    description = "The text editor for Gershwin Desktop";
+    license = lib.licenses.mit;
+    mainProgram = "TextEdit";
+    maintainers = with lib.maintainers; [
+      OulipianSummer
+    ];
+  };
+  platforms = lib.platforms.linux;
+}
