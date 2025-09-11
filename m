From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] spit: init at 0.1
Date: Thu, 11 Sep 2025 17:06:28 +0000
Message-ID: <442100.patch.8049a478ff03@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/8049a478ff03e7fa37af59f69065abf1ed8fefbc
X-GitHub-Login: qweered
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
