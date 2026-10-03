From: "karitham" <kar@karitham.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] genqlient: init at 0.8.1-unstable-2026-08-25
Date: Sat, 03 Oct 2026 20:51:43 +0000
Message-ID: <569959.patch.468e3e5df215@nixpkgs.nixlore.dev>
In-Reply-To: <569959@nixpkgs.nixlore.dev>
References: <569959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569959/commits/468e3e5df215957bf3b6cbfd7ddb5dff6dd89e64
X-GitHub-Login: karitham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's latest tag is v0.8.1; this pins main at 8d029a3, which includes fixes not yet released (deadlock, data race, --version).

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ge/genqlient/package.nix | 31 +++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ge/genqlient/package.nix

diff --git a/pkgs/by-name/ge/genqlient/package.nix b/pkgs/by-name/ge/genqlient/package.nix
new file mode 100644
index 000000000000..cc00a7165b44
--- /dev/null
+++ b/pkgs/by-name/ge/genqlient/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "genqlient";
+  version = "0.8.1-unstable-2026-08-25";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Khan";
+    repo = "genqlient";
+    rev = "8d029a3f38e6259fbb618a635a3c811cee8afdc4";
+    hash = "sha256-AhOdnJo0F3dSCIJGiR+oUNE/254Y+wLDkCjz0uXzkkc=";
+  };
+
+  vendorHash = "sha256-uAbiX8UUq+Rv73lTjBBUdj/GMjayaetyV7FI45ee214=";
+
+  subPackages = [ "." ];
+
+  meta = {
+    description = "GraphQL client generator for Go";
+    homepage = "https://github.com/Khan/genqlient";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ karitham ];
+    mainProgram = "genqlient";
+  };
+}
