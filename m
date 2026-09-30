From: "y3" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinless: init at 0-unstable-2026-08-06
Date: Wed, 30 Sep 2026 07:40:13 +0000
Message-ID: <568520.patch.00d69ba2b4c9@nixpkgs.nixlore.dev>
In-Reply-To: <568520@nixpkgs.nixlore.dev>
References: <568520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568520/commits/00d69ba2b4c9f68508498e7ce6bc97f07ede46d1
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinless/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pi/pinless/package.nix

diff --git a/pkgs/by-name/pi/pinless/package.nix b/pkgs/by-name/pi/pinless/package.nix
new file mode 100644
index 000000000000..745db720953a
--- /dev/null
+++ b/pkgs/by-name/pi/pinless/package.nix
@@ -0,0 +1,29 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule {
+  pname = "pinless";
+  version = "0-unstable-2026-08-06";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bunk-im";
+    repo = "pinless";
+    rev = "87b560c911186b64b6337baa2e64658977891c7e";
+    hash = "sha256-IVPSFqutAUH4AWnGXjuN81Q004YeaY5sO0uf+/cqC7Q=";
+  };
+
+  vendorHash = "sha256-Ef2XLxGq8TO3WVh9EvLE30Is2CBwH4pqXxkq1tcuR0Q=";
+
+  meta = {
+    homepage = "https://github.com/bunk-im/pinless";
+    description = "Privacy-focused frontend for Pinterest";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ yarn ];
+    platforms = lib.platforms.unix;
+    mainProgram = "pinless";
+  };
+}
