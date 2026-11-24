From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fdip: init at 0-unstable-2025-07-18
Date: Tue, 24 Nov 2026 11:41:54 +0000
Message-ID: <592532.patch.6bfab21f0fe1@nixpkgs.nixlore.dev>
In-Reply-To: <592532@nixpkgs.nixlore.dev>
References: <592532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592532/commits/6bfab21f0fe18bccd9faaa08cd6deaecbf603105
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdip/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/fd/fdip/package.nix

diff --git a/pkgs/by-name/fd/fdip/package.nix b/pkgs/by-name/fd/fdip/package.nix
new file mode 100644
index 000000000000..8f4e4109ad85
--- /dev/null
+++ b/pkgs/by-name/fd/fdip/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  eigen,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation {
+  pname = "fdip";
+  version = "0-unstable-2025-07-18";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.desy.de";
+    owner = "thomas.white";
+    repo = "fdip";
+    rev = "631792e90ed2c3e226dce77bf97917305293ac66";
+    hash = "sha256-7hFaPwLGzitwHwaaYIp2kVCUreo6ILwbQqYPAyyiDNU=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [ eigen ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Fast Diffraction Image Processing library";
+    homepage = "https://www.mdpi.com/2073-4352/14/2/164";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pmiddend ];
+    platforms = lib.platforms.unix;
+  };
+}
