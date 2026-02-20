From: "mikaeladev" <100416544+mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvibrant: init at 1.1.0
Date: Fri, 20 Feb 2026 10:50:56 +0000
Message-ID: <492430.patch.05fda05ad3a5@nixpkgs.nixlore.dev>
In-Reply-To: <492430@nixpkgs.nixlore.dev>
References: <492430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492430/commits/05fda05ad3a53336e694c48e2693cc477a489d66
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvibrant/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvibrant/package.nix

diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
new file mode 100644
index 000000000000..afabbff94736
--- /dev/null
+++ b/pkgs/by-name/nv/nvibrant/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nvibrant";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Tremeschin";
+    repo = "nvibrant";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-RZIi1V3hcwZdaI84Nd0YSQOjDng9/ZDg7aqfTL7GJIU=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  mesonBuildType = "release";
+
+  meta = with lib; {
+    description = "Configure NVIDIA's Digital Vibrance on Wayland";
+    homepage = "https://github.com/Tremeschin/nvibrant";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.mikaeladev ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "nvibrant";
+  };
+})
