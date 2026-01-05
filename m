From: =?utf-8?q?David_Wei=C3=9Fe?= <david.weisse@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] json-patch: init at 5.9.11
Date: Mon, 05 Jan 2026 06:00:14 +0000
Message-ID: <477048.patch.acc54a1ed1f3@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048/commits/acc54a1ed1f3a65c78966fd13feeae456cd2eb8b
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-patch/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/js/json-patch/package.nix

diff --git a/pkgs/by-name/js/json-patch/package.nix b/pkgs/by-name/js/json-patch/package.nix
new file mode 100644
index 000000000000..d8c1b4c239f4
--- /dev/null
+++ b/pkgs/by-name/js/json-patch/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "json-patch";
+  version = "5.9.11";
+
+  src = fetchFromGitHub {
+    owner = "evanphx";
+    repo = "json-patch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lRgz3Bw2mwQSfXvXmKUcWfexEf3YHBFy47tqWB6lzWs=";
+  };
+
+  modRoot = "v5";
+
+  vendorHash = "sha256-W6XVd68MS0ungMgam8jefYMVhyiN6/DB+bliFzs2rdk=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [ "-s" ];
+
+  meta = {
+    description = "CLI tool for applying RFC6902 patches";
+    homepage = "https://github.com/evanphx/json-patch";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ davidweisse ];
+    mainProgram = "json-patch";
+  };
+})
