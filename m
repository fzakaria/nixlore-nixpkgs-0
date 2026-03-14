From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] email-oauth2-proxy: 2025-10-04 -> 2025-10-04
Date: Sat, 14 Mar 2026 07:02:23 +0000
Message-ID: <499765.patch.bf968291ba1b@nixpkgs.nixlore.dev>
In-Reply-To: <499765@nixpkgs.nixlore.dev>
References: <499765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499765/commits/bf968291ba1bec8faa3fc3788ce6ec8dbb65c2f4
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/em/email-oauth2-proxy/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/em/email-oauth2-proxy/package.nix

diff --git a/pkgs/by-name/em/email-oauth2-proxy/package.nix b/pkgs/by-name/em/email-oauth2-proxy/package.nix
new file mode 100644
index 000000000000..c71529db0276
--- /dev/null
+++ b/pkgs/by-name/em/email-oauth2-proxy/package.nix
@@ -0,0 +1,42 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "email-oauth2-proxy";
+  version = "2025-10-04";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonrob";
+    repo = "email-oauth2-proxy";
+    tag = version;
+    hash = "sha256-ZWacjTO+2xeZv8lwcU5tFYsF61p7hduPQB1iOCSdeS4=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+  dependencies = with python3Packages; [
+    cryptography
+    prompt-toolkit
+    pyasyncore
+    pyjwt
+    # GUI dependencies
+    packaging
+    pillow
+    pystray
+    pywebview
+    timeago
+  ];
+
+  pythonImportsCheck = [ "emailproxy" ];
+
+  meta = {
+    changelog = "https://github.com/simonrob/email-oauth2-proxy/releases/tag/${version}";
+    mainProgram = "emailproxy";
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "IMAP/POP/SMTP proxy that transparently adds OAuth 2.0 authentication for email clients";
+    homepage = "https://github.com/simonrob/email-oauth2-proxy";
+    license = with lib.licenses; [ asl20 ];
+  };
+}
