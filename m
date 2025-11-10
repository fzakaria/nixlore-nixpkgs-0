From: "quasigod" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uro: init at 1.0.2
Date: Mon, 10 Nov 2025 19:39:24 +0000
Message-ID: <460448.patch.e3e77104b2db@nixpkgs.nixlore.dev>
In-Reply-To: <460448@nixpkgs.nixlore.dev>
References: <460448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460448/commits/e3e77104b2dbfff43d45b57ebc5ee1cf99382ce0
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/uro/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ur/uro/package.nix

diff --git a/pkgs/by-name/ur/uro/package.nix b/pkgs/by-name/ur/uro/package.nix
new file mode 100644
index 000000000000..70789f793f24
--- /dev/null
+++ b/pkgs/by-name/ur/uro/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "uro";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "s0md3v";
+    repo = "uro";
+    rev = version;
+    hash = "sha256-aDFUyWkje4TqsmxnPfQAhf2k4rFMdibxfHHvQks9yRA=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  meta = {
+    description = "declutters url lists for crawling/pentesting";
+    homepage = "https://github.com/s0md3v/uro";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.michaelBelsanti ];
+    mainProgram = "uro";
+  };
+}
