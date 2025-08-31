From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spit: init at 0.1
Date: Sun, 31 Aug 2025 15:48:14 +0000
Message-ID: <438953.patch.4d63e0d216b2@nixpkgs.nixlore.dev>
In-Reply-To: <438953@nixpkgs.nixlore.dev>
References: <438953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438953/commits/4d63e0d216b2e05185226589867aae64f828d5d0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spit/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/sp/spit/package.nix

diff --git a/pkgs/by-name/sp/spit/package.nix b/pkgs/by-name/sp/spit/package.nix
new file mode 100644
index 000000000000..77c1ba137dd8
--- /dev/null
+++ b/pkgs/by-name/sp/spit/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  installShellFiles,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "spit";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "leahneukirchen";
+    repo = "spit";
+    tag = "v${version}";
+    hash = "sha256-bvcx+bQyi5tWDwuqdOv2h6q1ZSEHO9bHV2lfvRhL7iw=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 spit -t "$out/bin"
+    installManPage spit.1
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Atomically create a file with content";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.cc0;
+    homepage = "https://git.vuxu.org/spit/";
+    maintainers = [ lib.maintainers.sternenseemann ];
+    mainProgram = "spit";
+  };
+}
