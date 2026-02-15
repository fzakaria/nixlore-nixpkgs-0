From: "LeFaucheur0769" <kali.lefaucheur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added rustfetch
Date: Sun, 15 Feb 2026 17:15:18 +0000
Message-ID: <490756.patch.ce3b1eccec5f@nixpkgs.nixlore.dev>
In-Reply-To: <490756@nixpkgs.nixlore.dev>
References: <490756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490756/commits/ce3b1eccec5f4ce604818d7ac8e60f580e819a7d
X-GitHub-Login: LeFaucheur0769
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfetch/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustfetch/package.nix

diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
new file mode 100644
index 000000000000..13d6e4fa91a6
--- /dev/null
+++ b/pkgs/by-name/ru/rustfetch/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rustfetch";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "lemuray";
+    repo = "rustfetch";
+    rev = "v${version}";
+    hash = "sha256-iGcxDKl36kbEi+OiH4gB2+HxP37bpqAMZguIXDzq3Jw=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+
+    # The source contains the binary already (from the GitHub release)
+    # Find and install the binary
+    find . -name "${pname}" -type f -executable -exec cp {} $out/bin/ \;
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Rustfetch is a CLI tool designed to fetch system information in the fastest and safest way possible while still keeping it visually appealing, inspired by neofetch and fastfetch.";
+    homepage = "https://github.com/lemuray/rustfetch";
+    license = lib.licenses.mit;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [
+      LeFaucheur0769
+    ];
+    mainProgram = "rustfetch";
+  };
+}
