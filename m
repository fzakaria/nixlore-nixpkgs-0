From: "Leni Aniva" <a@leni.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proxytunnel: init at 1.12.3
Date: Fri, 20 Mar 2026 05:50:31 +0000
Message-ID: <501526.patch.b0d2f0b30a2a@nixpkgs.nixlore.dev>
In-Reply-To: <501526@nixpkgs.nixlore.dev>
References: <501526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501526/commits/b0d2f0b30a2a4223c25ad53579864bc0113e7079
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxytunnel/package.nix | 47 +++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pr/proxytunnel/package.nix

diff --git a/pkgs/by-name/pr/proxytunnel/package.nix b/pkgs/by-name/pr/proxytunnel/package.nix
new file mode 100644
index 000000000000..61e5b5864481
--- /dev/null
+++ b/pkgs/by-name/pr/proxytunnel/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  openssl,
+  fetchFromGitHub,
+  versionCheckHook,
+  asciidoc,
+  xmlto,
+  docbook-xsl-nons,
+  docbook_xml_dtd_45,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "proxytunnel";
+  version = "1.12.3";
+
+  src = fetchFromGitHub {
+    owner = "proxytunnel";
+    repo = "proxytunnel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+IRbL3VcnW+uYLIkwvaFJ8zBYbQAkqmzVluDsCrdURk=";
+  };
+
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [
+    asciidoc
+    xmlto
+    docbook-xsl-nons
+    docbook_xml_dtd_45
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    mainProgram = "proxytunnel";
+    homepage = "http://proxytunnel.sf.net/";
+    description = "Stealth tunneling through HTTP(S) proxies";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Only;
+    changelog = "https://github.com/proxytunnel/proxytunnel/raw/${finalAttrs.src.tag}/CHANGES";
+    maintainers = with lib.maintainers; [
+      lenianiva
+    ];
+  };
+})
