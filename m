From: "Toni Tauro" <eye@eyenx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] webdump: init at 0.2
Date: Thu, 16 Apr 2026 08:19:54 +0000
Message-ID: <510525.patch.7ba3ad3ccd88@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/7ba3ad3ccd88f4168c6f62377898e22eefaa7d85
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Toni Tauro <eye@eyenx.ch>
---
 pkgs/by-name/we/webdump/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/we/webdump/package.nix

diff --git a/pkgs/by-name/we/webdump/package.nix b/pkgs/by-name/we/webdump/package.nix
new file mode 100644
index 000000000000..49b5aa52c996
--- /dev/null
+++ b/pkgs/by-name/we/webdump/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchgit,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "webdump";
+  version = "0.2";
+
+  src = fetchgit {
+    url = "git://git.codemadness.org/webdump";
+    tag = finalAttrs.version;
+    hash = "sha256-YtgZkAnbQkIr2fhUYpSp/PaduuBFjxIkrkaROxrmT/0=";
+  };
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    homepage = "https://www.codemadness.org/git/webdump";
+    description = "HTML to plain-text converter for webpages";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ eyenx ];
+    mainProgram = "webdump";
+  };
+})
