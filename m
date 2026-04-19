From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtsfmt: init at 0.8.0
Date: Sun, 19 Apr 2026 20:14:25 +0000
Message-ID: <511544.patch.64c58ed90f69@nixpkgs.nixlore.dev>
In-Reply-To: <511544@nixpkgs.nixlore.dev>
References: <511544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511544/commits/64c58ed90f69324707b553f1c8811a614b174ab7
X-GitHub-Login: luna-the-tuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtsfmt/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/dt/dtsfmt/package.nix

diff --git a/pkgs/by-name/dt/dtsfmt/package.nix b/pkgs/by-name/dt/dtsfmt/package.nix
new file mode 100644
index 000000000000..be7b41f01ce4
--- /dev/null
+++ b/pkgs/by-name/dt/dtsfmt/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dtsfmt";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mskelton";
+    repo = "dtsfmt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2DKfmWnz9Iaxs4VN16BHOzsncEFXaX2mwR2Ta9AyYn0=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-BbX/IEfn5qhyW/IkgARfxD0rTx+hcoq8TmoDmUqclHQ=";
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Auto formatter for device tree files";
+    homepage = "https://github.com/mskelton/dtsfmt";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ toodeluna ];
+    mainProgram = "dtsfmt";
+  };
+})
