From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otio: init at 0.17.0
Date: Tue, 22 Jul 2025 10:14:23 +0000
Message-ID: <427412.patch.24e9218ae92f@nixpkgs.nixlore.dev>
In-Reply-To: <427412@nixpkgs.nixlore.dev>
References: <427412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427412/commits/24e9218ae92faaf24fee57f2290d61abe3d8afc4
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otio/package.nix | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ot/otio/package.nix

diff --git a/pkgs/by-name/ot/otio/package.nix b/pkgs/by-name/ot/otio/package.nix
new file mode 100644
index 000000000000..8b5f3edffd1d
--- /dev/null
+++ b/pkgs/by-name/ot/otio/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  imath,
+  python3,
+  rapidjson,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "otio";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "AcademySoftwareFoundation";
+    repo = "OpenTimelineIO";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-53KXjbhHxuEtu6iRGWrirvFamuZ/WbOTcKCfs1iqKmM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  buildInputs = [
+    imath
+    rapidjson
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "OTIO_PYTHON_INSTALL" false)
+    (lib.cmakeBool "OTIO_DEPENDENCIES_INSTALL" false)
+    (lib.cmakeBool "OTIO_FIND_IMATH" true)
+    (lib.cmakeBool "OTIO_SHARED_LIBS" true)
+    (lib.cmakeBool "OTIO_AUTOMATIC_SUBMODULES" false)
+  ];
+
+  meta = {
+    description = "Interchange format and API for editorial cut information";
+    homepage = "http://opentimeline.io/";
+    changelog = "https://github.com/AcademySoftwareFoundation/OpenTimelineIO/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+  };
+})
