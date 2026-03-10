From: "Inarizxc" <veprevmaksim08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rawst: init at 0.8.1
Date: Tue, 10 Mar 2026 15:58:29 +0000
Message-ID: <498573.patch.dee9dea59ae5@nixpkgs.nixlore.dev>
In-Reply-To: <498573@nixpkgs.nixlore.dev>
References: <498573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498573/commits/dee9dea59ae5188823f3d2aef8f22021b5a6c32a
X-GitHub-Login: Inarizxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rawst/package.nix | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ra/rawst/package.nix

diff --git a/pkgs/by-name/ra/rawst/package.nix b/pkgs/by-name/ra/rawst/package.nix
new file mode 100644
index 000000000000..423ede12b02a
--- /dev/null
+++ b/pkgs/by-name/ra/rawst/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "rawst";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "Jupiee";
+    repo = "rawst";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-+uhE80XoZyMBV+nmlP+C5DfoB+z4tyK69XGsuALxROs=";
+  };
+
+  cargoHash = "sha256-wS1dR6r3/4sg4DCMR8QZjbHgiSEhuu/v4MqJ6LxEKtY=";
+  env.RUSTC_BOOTSTRAP = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cli downloader, written in rust";
+    homepage = "https://github.com/Jupiee/rawst";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ Inarizxc ];
+    platforms = lib.platforms.linux;
+    mainProgram = "rawst";
+  };
+})
