From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libjuice: init at 1.7.1
Date: Mon, 11 May 2026 23:48:48 +0000
Message-ID: <519201.patch.b4d03999ac55@nixpkgs.nixlore.dev>
In-Reply-To: <519201@nixpkgs.nixlore.dev>
References: <519201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519201/commits/b4d03999ac554cc6250b19f29001a15009cefd88
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjuice/juice.pc    |  8 +++++
 pkgs/by-name/li/libjuice/package.nix | 50 ++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/li/libjuice/juice.pc
 create mode 100644 pkgs/by-name/li/libjuice/package.nix

diff --git a/pkgs/by-name/li/libjuice/juice.pc b/pkgs/by-name/li/libjuice/juice.pc
new file mode 100644
index 000000000000..3cdd47ebf246
--- /dev/null
+++ b/pkgs/by-name/li/libjuice/juice.pc
@@ -0,0 +1,8 @@
+libdir=@out@/lib
+includedir=@dev@/include
+
+Name: @pname@
+Description: @description@
+Version: @version@
+Cflags: -I${includedir}/juice
+Libs: -L${libdir} -ljuice
diff --git a/pkgs/by-name/li/libjuice/package.nix b/pkgs/by-name/li/libjuice/package.nix
new file mode 100644
index 000000000000..d194e0503483
--- /dev/null
+++ b/pkgs/by-name/li/libjuice/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+
+  cmake,
+  fetchFromGitHub,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libjuice";
+  version = "1.7.1";
+
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "paullouisageneau";
+    repo = "libjuice";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dFZ4IpcNpPJwfamJHAvc0pwAZu2DT/af4VraXx/fdRc=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  postInstall = ''
+    mkdir -p $dev/lib/pkgconfig
+    substitute ${builtins.path { path = ./juice.pc; }} $dev/lib/pkgconfig/juice.pc \
+      --subst-var out \
+      --subst-var dev \
+      --subst-var pname \
+      --subst-var version \
+      --subst-var-by description ${lib.escapeShellArg finalAttrs.meta.description}
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Library for opening bidirectional UDP streams with NAT traversal";
+    homepage = "https://github.com/paullouisageneau/libjuice";
+    downloadPage = "https://github.com/paullouisageneau/libjuice/releases";
+    changelog = "https://github.com/paullouisageneau/libjuice/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    maintainers = [ lib.maintainers.shelvacu ];
+    platforms = lib.platforms.all;
+  };
+})
