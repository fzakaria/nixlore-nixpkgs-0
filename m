From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bouncarr: init at 1.0.0
Date: Tue, 16 Jun 2026 08:05:06 +0000
Message-ID: <532226.patch.bcf543e4f29b@nixpkgs.nixlore.dev>
In-Reply-To: <532226@nixpkgs.nixlore.dev>
References: <532226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532226/commits/bcf543e4f29b2b95c32c19f5055fcdcd25e6c8aa
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/bo/bouncarr/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/bo/bouncarr/package.nix

diff --git a/pkgs/by-name/bo/bouncarr/package.nix b/pkgs/by-name/bo/bouncarr/package.nix
new file mode 100644
index 000000000000..0a60210b3900
--- /dev/null
+++ b/pkgs/by-name/bo/bouncarr/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "bouncarr";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "teknostom";
+    repo = "bouncarr";
+    tag = finalAttrs.version;
+    hash = "sha256-+LwI6gPdoIKp8Nwhjg7Tlo5ckT2UGRizj/XIC0LBCZ8=";
+  };
+
+  cargoHash = "sha256-rWkjLV8H8ryrUd+3VOVq90XIyNsRnavCAmw0NYKWpgQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Authentication proxy for the *arr stack using Jellyfin SSO";
+    homepage = "https://github.com/teknostom/bouncarr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+    mainProgram = "bouncarr";
+  };
+})
