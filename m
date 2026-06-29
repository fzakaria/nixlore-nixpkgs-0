From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] locker: init at 4.0.1
Date: Mon, 29 Jun 2026 15:19:56 +0000
Message-ID: <536702.patch.0ab7cd972d82@nixpkgs.nixlore.dev>
In-Reply-To: <536702@nixpkgs.nixlore.dev>
References: <536702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536702/commits/0ab7cd972d82041ba5162137f5ff4d1256fe8771
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/locker/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/lo/locker/package.nix

diff --git a/pkgs/by-name/lo/locker/package.nix b/pkgs/by-name/lo/locker/package.nix
new file mode 100644
index 000000000000..1d5f474146b6
--- /dev/null
+++ b/pkgs/by-name/lo/locker/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "locker";
+  version = "4.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tgirlcloud";
+    repo = "locker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rVW2OcRG2h5G46UdRLYeZ5A0Gmca2fj5rRbZzMeDqqc=";
+  };
+
+  cargoHash = "sha256-gfhOOgZ8wkqbcghcCGCBMtImLfZazR2Dg/FgnjbofAg=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A linter for your flake.lock file";
+    homepage = "https://github.com/tgirlcloud/locker";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ isabelroses ];
+    mainProgram = "locker";
+  };
+})
