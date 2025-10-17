From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uni-algo: init at 1.2.0
Date: Fri, 17 Oct 2025 02:24:00 +0000
Message-ID: <452792.patch.b3605e26ae5b@nixpkgs.nixlore.dev>
In-Reply-To: <452792@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792/commits/b3605e26ae5becc3706698342bde34b5ffc54dbf
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uni-algo/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/un/uni-algo/package.nix

diff --git a/pkgs/by-name/un/uni-algo/package.nix b/pkgs/by-name/un/uni-algo/package.nix
new file mode 100644
index 000000000000..fcb105180de9
--- /dev/null
+++ b/pkgs/by-name/un/uni-algo/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uni-algo";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "uni-algo";
+    repo = "uni-algo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IyQrL/DWDj87GplSGJC4iQJAzNURLh9TRko5l+EIfuU=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Unicode Algorithms Implementation for C/C++";
+    homepage = "https://github.com/uni-algo/uni-algo";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ typedrat ];
+  };
+})
