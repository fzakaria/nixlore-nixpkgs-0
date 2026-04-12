From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remarkable-tablet-driver: init at unstable-2025-10-28
Date: Sun, 12 Apr 2026 14:05:40 +0000
Message-ID: <509272.patch.1cd4de234b6b@nixpkgs.nixlore.dev>
In-Reply-To: <509272@nixpkgs.nixlore.dev>
References: <509272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509272/commits/1cd4de234b6b3c046e73095995596bc029205dc1
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/remarkable-tablet-driver/package.nix   | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/re/remarkable-tablet-driver/package.nix

diff --git a/pkgs/by-name/re/remarkable-tablet-driver/package.nix b/pkgs/by-name/re/remarkable-tablet-driver/package.nix
new file mode 100644
index 000000000000..975a9897734c
--- /dev/null
+++ b/pkgs/by-name/re/remarkable-tablet-driver/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  libssh,
+}:
+
+stdenv.mkDerivation {
+  pname = "remarkable-tablet-driver";
+  version = "unstable-2025-10-28";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "FreeCap23";
+    repo = "reMarkable-tablet-driver";
+    rev = "dab7a35c2fc82a8c9173b9685dcda4a45d881165";
+    sha256 = "sha256-AQhDKzxN+Gkuv0W+P53Xh4pM/iiq8zvKacPXMPYlbW8=";
+  };
+
+  # Build errors when format hardening is enabled:
+  #   cc1: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
+  hardeningDisable = [ "format" ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libssh
+  ];
+
+  meta = with lib; {
+    description = "A userspace tablet driver on Linux for the reMarkable Paper Table";
+    mainProgram = "rmTabletDriver";
+    homepage = "https://github.com/FreeCap23/reMarkable-tablet-driver";
+    platforms = platforms.linux;
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ pamplemousse ];
+  };
+}
