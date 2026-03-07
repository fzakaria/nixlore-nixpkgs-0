From: "Noah765" <noah.landgraf@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nestix: init at 0.1.0
Date: Sat, 07 Mar 2026 18:50:15 +0000
Message-ID: <497670.patch.5d8296c9521a@nixpkgs.nixlore.dev>
In-Reply-To: <497670@nixpkgs.nixlore.dev>
References: <497670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497670/commits/5d8296c9521aa6a2cc7b4c1062e18a1a0eb09bf3
X-GitHub-Login: Noah765
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nestix/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ne/nestix/package.nix

diff --git a/pkgs/by-name/ne/nestix/package.nix b/pkgs/by-name/ne/nestix/package.nix
new file mode 100644
index 000000000000..1344b8966182
--- /dev/null
+++ b/pkgs/by-name/ne/nestix/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nestix";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Noah765";
+    repo = "nestix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y5eYqyTgsrtEVf+Ypszt5x0qo1NHSv5YIhGuIIie7ec=";
+  };
+
+  cargoHash = "sha256-k4Ew8ezkmC2ThWcRCH2shkWrj1chdxNbHOrzguO6lTw=";
+
+  meta = {
+    description = "Structural Nix code formatter";
+    homepage = "https://github.com/Noah765/nestix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Noah765 ];
+    mainProgram = "nestix";
+  };
+})
