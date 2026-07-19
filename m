From: "ItzEmoji" <no-reply@itzemoji.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] aeroflare: init at 1.11.0
Date: Sun, 19 Jul 2026 18:01:34 +0000
Message-ID: <543567.patch.f8fd2c4b0dcf@nixpkgs.nixlore.dev>
In-Reply-To: <543567@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567/commits/f8fd2c4b0dcffe8cef5b8c82d7feb421dcdc4f81
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeroflare/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ae/aeroflare/package.nix

diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
new file mode 100644
index 000000000000..be4cb66e1a72
--- /dev/null
+++ b/pkgs/by-name/ae/aeroflare/package.nix
@@ -0,0 +1,47 @@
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
+  __structuredAttrs = true;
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
+  passthru.tests.version = pkgs.runCommand "aeroflare-version" { } ''
+    ${finalAttrs.finalPackage}/bin/aeroflare version \
+      | grep "^aeroflare version ${finalAttrs.version}$"
+    touch "$out"
+    '';
+
+  meta = with lib; {
+    description = "The OCI-based Nix-Binary-Cache written in Go";
+    homepage = "https://github.com/itzemoji/aeroflare";
+    changelog = "https://github.com/itzemoji/aeroflare/blob/v${finalAttrs.version}/CHANGELOG.md";
+    platforms = platforms.unix;
+    license = licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ itzemoji ];
+    mainProgram = "aeroflare";
+  };
+})
