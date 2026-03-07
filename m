From: "Toomoch" <vallsfustearnau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vali: init at version 0.1.1
Date: Sat, 07 Mar 2026 12:18:30 +0000
Message-ID: <497540.patch.a6ab8ff8e430@nixpkgs.nixlore.dev>
In-Reply-To: <497540@nixpkgs.nixlore.dev>
References: <497540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497540/commits/a6ab8ff8e430610335e0c9f973122a3c6ed79203
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vali/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/va/vali/package.nix

diff --git a/pkgs/by-name/va/vali/package.nix b/pkgs/by-name/va/vali/package.nix
new file mode 100644
index 000000000000..ce87c97fc22e
--- /dev/null
+++ b/pkgs/by-name/va/vali/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  pkg-config,
+  aml,
+  json_c,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vali";
+  version = "0.1.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "emersion";
+    repo = "vali";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u7tJi3qHT2HEMa+E9RwcvRyrLuBA5o14ID8Kl3xkzHc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+  propagatedBuildInputs = [
+    json_c
+    aml
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "A C library and code generator for Varlink";
+    mainProgram = "vali";
+    homepage = "https://gitlab.freedesktop.org/emersion/vali";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.macaquinyho ];
+    platforms = lib.platforms.linux;
+  };
+})
