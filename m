From: "Alejandro Quintanar" <alejandro@quihel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] term39: init at 1.5.1
Date: Thu, 05 Mar 2026 13:38:44 +0000
Message-ID: <496895.patch.aca2bae12701@nixpkgs.nixlore.dev>
In-Reply-To: <496895@nixpkgs.nixlore.dev>
References: <496895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496895/commits/aca2bae1270172482b5174f0a0e0924314e8119c
X-GitHub-Login: alejandroqh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/term39/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/te/term39/package.nix

diff --git a/pkgs/by-name/te/term39/package.nix b/pkgs/by-name/te/term39/package.nix
new file mode 100644
index 000000000000..11844b144293
--- /dev/null
+++ b/pkgs/by-name/te/term39/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  pam,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "term39";
+  version = "1.5.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "alejandroqh";
+    repo = "term39";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IFJXBTjGedDl+FY7HDE5p+jYqA3c5EHHxQfn8hPY/es=";
+  };
+
+  cargoHash = "sha256-RguJr5xtuLcn4OO/8hmg06AmUT6WPzGtCpB0J+xw8+I=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    pam
+  ];
+
+  meta = {
+    description = "Modern, retro-styled terminal multiplexer with a classic MS-DOS aesthetic";
+    homepage = "https://github.com/alejandroqh/term39";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alejandroqh ];
+    mainProgram = "term39";
+    platforms = lib.platforms.linux;
+  };
+})
