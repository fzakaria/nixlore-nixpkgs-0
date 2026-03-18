From: "Toni Tauro" <eye@eyenx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webdump: init at 0.2
Date: Wed, 18 Mar 2026 13:51:04 +0000
Message-ID: <501026.patch.3e6f83e9245b@nixpkgs.nixlore.dev>
In-Reply-To: <501026@nixpkgs.nixlore.dev>
References: <501026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501026/commits/3e6f83e9245b03d356697ff0f9150adaf33c3090
X-GitHub-Login: eyenx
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
