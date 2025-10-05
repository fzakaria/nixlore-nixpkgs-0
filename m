From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imgui-file-dialog: init at 0.6.8
Date: Sun, 05 Oct 2025 02:57:40 +0000
Message-ID: <448722.patch.19df1d9e7756@nixpkgs.nixlore.dev>
In-Reply-To: <448722@nixpkgs.nixlore.dev>
References: <448722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448722/commits/19df1d9e775663371738f51e27d6317a4a941737
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgui-file-dialog/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/im/imgui-file-dialog/package.nix

diff --git a/pkgs/by-name/im/imgui-file-dialog/package.nix b/pkgs/by-name/im/imgui-file-dialog/package.nix
new file mode 100644
index 000000000000..9e0ad4f30025
--- /dev/null
+++ b/pkgs/by-name/im/imgui-file-dialog/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  cmake,
+  fetchFromGitHub,
+  imgui,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "imgui-file-dialog";
+  version = "0.6.8";
+
+  src = fetchFromGitHub {
+    owner = "aiekick";
+    repo = "ImGuiFileDialog";
+    tag = "v${version}";
+    hash = "sha256-v5ROW4o4of3tUGMN/p/CNH1eWT+RNRlWvhI84HUMEGo=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ imgui ];
+
+  # Propagate imgui so users can find the headers (ImGuiFileDialog.h includes imgui.h)
+  propagatedBuildInputs = [ imgui ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Full featured file dialog for Dear ImGui";
+    homepage = "https://github.com/aiekick/ImGuiFileDialog";
+    changelog = "https://github.com/aiekick/ImGuiFileDialog/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ZZBaron ];
+    platforms = lib.platforms.all;
+  };
+}
