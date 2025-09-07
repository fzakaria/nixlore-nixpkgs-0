From: "Srylax" <71783705+Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lacy: init at 0.5.1
Date: Sun, 07 Sep 2025 10:27:00 +0000
Message-ID: <440869.patch.a0bf33115e5b@nixpkgs.nixlore.dev>
In-Reply-To: <440869@nixpkgs.nixlore.dev>
References: <440869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440869/commits/a0bf33115e5b7044bb93a48ece2b404b4e42ccb0
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lacy/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/la/lacy/package.nix

diff --git a/pkgs/by-name/la/lacy/package.nix b/pkgs/by-name/la/lacy/package.nix
new file mode 100644
index 000000000000..1ddc3fb64f23
--- /dev/null
+++ b/pkgs/by-name/la/lacy/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lacy";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "timothebot";
+    repo = "lacy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-blQPIw8Ct+TGRuy+ybYr9rdlfOZdvAbhsB8sfwugS/w=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  cargoHash = "sha256-rNTRcQJptVi/ruCd56oHHN9n+Z3NhUNyrvXf27Sovtw=";
+
+  meta = {
+    description = "Fast magical cd alternative for lacy terminal navigators";
+    homepage = "https://github.com/timothebot/lacy";
+    platforms = lib.platforms.all;
+    license = lib.licenses.mit;
+    mainProgram = "lacy";
+    maintainers = with lib.maintainers; [ Srylax ];
+  };
+})
