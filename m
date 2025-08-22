From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openapv: init at 0.2.0.1
Date: Fri, 22 Aug 2025 19:24:52 +0000
Message-ID: <435958.patch.5f71158592f4@nixpkgs.nixlore.dev>
In-Reply-To: <435958@nixpkgs.nixlore.dev>
References: <435958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435958/commits/5f71158592f4fec1a591ddc85235efaa25e7c95e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapv/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/op/openapv/package.nix

diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
new file mode 100644
index 000000000000..b4f7e162b8b5
--- /dev/null
+++ b/pkgs/by-name/op/openapv/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  writeText,
+  fetchFromGitHub,
+  cmake,
+}:
+let
+  # Requires an /etc/os-release file, so we override it with this.
+  osRelease = writeText "os-release" ''ID=NixOS'';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openapv";
+  version = "0.2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "AcademySoftwareFoundation";
+    repo = "openapv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Edj3xQ7AcHcdIbg4o2FidAGZ06fUBltW+1ojJPoIktA=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "/etc/os-release" "${osRelease}"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    changelog = "https://github.com/AcademySoftwareFoundation/openapv/releases/tag/v${finalAttrs.version}";
+    description = "Reference implementation of the APV codec";
+    homepage = "https://github.com/AcademySoftwareFoundation/openapv";
+    license = [ lib.licenses.bsd3 ];
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+})
