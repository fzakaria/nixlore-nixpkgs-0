From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] venus-protocol: init at 1.1.3
Date: Tue, 10 Nov 2026 08:00:21 +0000
Message-ID: <585982.patch.275fb5a7b190@nixpkgs.nixlore.dev>
In-Reply-To: <585982@nixpkgs.nixlore.dev>
References: <585982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585982/commits/275fb5a7b1901b729b313b41a619eb39d821ee38
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/venus-protocol/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ve/venus-protocol/package.nix

diff --git a/pkgs/by-name/ve/venus-protocol/package.nix b/pkgs/by-name/ve/venus-protocol/package.nix
new file mode 100644
index 000000000000..fa0e7ebf20ce
--- /dev/null
+++ b/pkgs/by-name/ve/venus-protocol/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  nix-update-script,
+  python3,
+  python3Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "venus-protocol";
+  version = "1.1.3";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "virgl";
+    repo = "venus-protocol";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-epSb26uLAbHYBDr+ju6rzFu4ozD/LUpRuou6hA/BFRM=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    python3Packages.mako
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Venus virtio protocol specification";
+    homepage = "https://gitlab.freedesktop.org/virgl/venus-protocol";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ k900 ];
+    platforms = lib.platforms.all;
+  };
+})
