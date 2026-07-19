From: "ItzEmoji" <no-reply@itzemoji.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aeroflare: init at 1.11.0
Date: Sun, 19 Jul 2026 17:22:53 +0000
Message-ID: <543558.patch.d4944e4ff853@nixpkgs.nixlore.dev>
In-Reply-To: <543558@nixpkgs.nixlore.dev>
References: <543558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543558/commits/d4944e4ff853d70daf51a21421c71905f5cf8b37
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeroflare/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ae/aeroflare/package.nix

diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
new file mode 100644
index 000000000000..e7f33c72e533
--- /dev/null
+++ b/pkgs/by-name/ae/aeroflare/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkgs,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "aeroflare";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+    owner = "itzemoji";
+    repo = "aeroflare";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-4l0QVJAgKqS/tnMD6GncQdbefWPncmS4QDIz7QEiPrk=";
+  };
+
+  vendorHash = "sha256-H4jgc08mklolpHQNlcQx5JzpCDBYpujgoKFR2Ct8xR8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/itzemoji/aeroflare/internal/build.Version=${finalAttrs.version}"
+  ];
+
+  subPackages = [
+    "cmd/aeroflare"
+    "cmd/aeroflare-ci"
+  ];
+  passthru.tests.version =
+    pkgs.runCommand "aeroflare-version"
+      {
+        nativeBuildInputs = [ finalAttrs.finalPackage ];
+      }
+      ''
+        aeroflare version | grep "^aeroflare version ${finalAttrs.version}$"
+        touch "$out"
+      '';
+
+  meta = with lib; {
+    description = "The OCI-based Nix-Binary-Cache written in Go";
+    homepage = "https://github.com/itzemoji/aeroflare";
+    changelog = "https://github.com/itzemoji/aeroflare/blob/${finalAttrs.version}/CHANGELOG.md";
+    platforms = platforms.unix;
+    license = licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ itzemoji ];
+    mainProgram = "aeroflare";
+  };
+})
