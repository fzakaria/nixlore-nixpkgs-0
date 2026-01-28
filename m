From: "Brett Eisenberg" <brett@librum.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firewarden: init at 1.1.5
Date: Wed, 28 Jan 2026 17:21:22 +0000
Message-ID: <484794.patch.c1950eb53166@nixpkgs.nixlore.dev>
In-Reply-To: <484794@nixpkgs.nixlore.dev>
References: <484794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484794/commits/c1950eb5316670fdc83616416acd2c78b38ae16e
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewarden/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/fi/firewarden/package.nix

diff --git a/pkgs/by-name/fi/firewarden/package.nix b/pkgs/by-name/fi/firewarden/package.nix
new file mode 100644
index 000000000000..943409531156
--- /dev/null
+++ b/pkgs/by-name/fi/firewarden/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  firejail,
+  networkmanager,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "firewarden";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = "pigmonkey";
+    repo = "firewarden";
+    tag = version;
+    hash = "sha256-Nq3SIZsw68FI3VkK5QdqdIHkV8tgz/eK5YvsIn0yxaU=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 firewarden $out/bin/firewarden
+
+    wrapProgram $out/bin/firewarden \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          firejail
+          networkmanager
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open a program within a private Firejail sandbox";
+    longDescription = ''
+      Firewarden is a bash script that wraps application launches with Firejail
+      sandboxing, creating isolated environments with temporary filesystems.
+      It is particularly useful for mitigating harm caused by opening potentially
+      malicious files, such as PDFs and images.
+    '';
+    homepage = "https://github.com/pigmonkey/firewarden";
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.brett ];
+    platforms = lib.platforms.linux;
+    mainProgram = "firewarden";
+  };
+}
