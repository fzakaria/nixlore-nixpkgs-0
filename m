From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpwn-toolkit: init at 0-unstable-2026-08-20
Date: Sun, 23 Aug 2026 15:44:39 +0000
Message-ID: <555781.patch.539de100526a@nixpkgs.nixlore.dev>
In-Reply-To: <555781@nixpkgs.nixlore.dev>
References: <555781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555781/commits/539de100526a8e68360773db1232a79d0a59b720
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpwn-toolkit/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpwn-toolkit/package.nix

diff --git a/pkgs/by-name/gp/gpwn-toolkit/package.nix b/pkgs/by-name/gp/gpwn-toolkit/package.nix
new file mode 100644
index 000000000000..554be92708c4
--- /dev/null
+++ b/pkgs/by-name/gp/gpwn-toolkit/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  perl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gpwn-toolkit";
+  version = "0.1.0-unstable-2026-08-20";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gpwn-org";
+    repo = "gpwn-toolkit";
+    rev = "a5a03958097d54f7e91b9c39393a4bb7d2bc88ba";
+    hash = "sha256-xe8glMrzS7xpx+xQStxJIl5vxvsVvj1cHSx1QWx2sHk=";
+  };
+
+  cargoHash = "sha256-bPBOYLpQ97kzcOJe9jl2lP6lhDcj/HscWquYbhdDNSU=";
+
+  nativeBuildInputs = [ perl ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Collection of libraries and a TUI to test fiber GPON deployments";
+    homepage = "https://github.com/gpwn-org/gpwn-toolkit";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ felbinger ];
+    mainProgram = "gpwn-tui";
+  };
+})
