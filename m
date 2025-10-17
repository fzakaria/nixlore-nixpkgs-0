From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] croncpp: init at 2023.03.30
Date: Fri, 17 Oct 2025 02:23:59 +0000
Message-ID: <452792.patch.3974c53827d1@nixpkgs.nixlore.dev>
In-Reply-To: <452792@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792/commits/3974c53827d125d006662ea3ccda8391b9a11932
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croncpp/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/cr/croncpp/package.nix

diff --git a/pkgs/by-name/cr/croncpp/package.nix b/pkgs/by-name/cr/croncpp/package.nix
new file mode 100644
index 000000000000..db6430949da0
--- /dev/null
+++ b/pkgs/by-name/cr/croncpp/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "croncpp";
+  version = "2023.03.30";
+
+  src = fetchFromGitHub {
+    owner = "mariusbancila";
+    repo = "croncpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SBjNzy54OGEMemBp+c1gaH90Dc7ySL915z4E64cBWTI=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "C++11/14/17 header-only cross-platform library for handling CRON expressions";
+    homepage = "https://github.com/mariusbancila/croncpp";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ typedrat ];
+  };
+})
