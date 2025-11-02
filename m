From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] small: init at 0.2.2
Date: Sun, 02 Nov 2025 21:07:09 +0000
Message-ID: <457906.patch.540d7365649d@nixpkgs.nixlore.dev>
In-Reply-To: <457906@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906/commits/540d7365649d7de2a14725a0c270ef7af931a55a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/small/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/sm/small/package.nix

diff --git a/pkgs/by-name/sm/small/package.nix b/pkgs/by-name/sm/small/package.nix
new file mode 100644
index 000000000000..99aa50cff700
--- /dev/null
+++ b/pkgs/by-name/sm/small/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "small";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "alandefreitas";
+    repo = "small";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+aPieFls2u2A57CKQz/q+ZqGjNyscDlWDryAp3VM1Lk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "C++ small containers";
+    homepage = "https://github.com/alandefreitas/small";
+    license = lib.licenses.boost;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+})
