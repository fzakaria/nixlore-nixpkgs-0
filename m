From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volt: init at 1.5.0
Date: Fri, 20 Feb 2026 03:01:02 +0000
Message-ID: <492342.patch.5a5f4f36a69e@nixpkgs.nixlore.dev>
In-Reply-To: <492342@nixpkgs.nixlore.dev>
References: <492342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492342/commits/5a5f4f36a69eb7410f3a7822fda4f8e630ebb8ff
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volt/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/vo/volt/package.nix

diff --git a/pkgs/by-name/vo/volt/package.nix b/pkgs/by-name/vo/volt/package.nix
new file mode 100644
index 000000000000..fae896c4273c
--- /dev/null
+++ b/pkgs/by-name/vo/volt/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "volt";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "hqnna";
+    repo = "volt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o/wMeZca7ttTwRSqp5l6XmurDT1oClq7nvfv6WgnSj8=";
+  };
+
+  cargoHash = "sha256-HIae9ZpFsa/XCkoesAaiWaotNloYCz+Km9cICM6r4qE=";
+
+  meta = {
+    description = "Ergonomic terminal settings editor for the Amp coding agent";
+    homepage = "https://github.com/hqnna/volt";
+    license = lib.licenses.blueOak100;
+    maintainers = with lib.maintainers; [ qweered ];
+    mainProgram = "volt";
+  };
+})
