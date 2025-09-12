From: "Jeppe Fihl-Pearson" <jeppe@tenzer.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tf: init at 2.11.1
Date: Fri, 12 Sep 2025 21:22:45 +0000
Message-ID: <442480.patch.7f1c48cc9c28@nixpkgs.nixlore.dev>
In-Reply-To: <442480@nixpkgs.nixlore.dev>
References: <442480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442480/commits/7f1c48cc9c284a5860803d30ac6948cac25ee46c
X-GitHub-Login: Tenzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tf/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/tf/tf/package.nix

diff --git a/pkgs/by-name/tf/tf/package.nix b/pkgs/by-name/tf/tf/package.nix
new file mode 100644
index 000000000000..f59ced6c28a4
--- /dev/null
+++ b/pkgs/by-name/tf/tf/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tf";
+  version = "2.11.1";
+
+  src = fetchFromGitHub {
+    owner = "dex4er";
+    repo = "tf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EWD6BfOAZR/PucDhJmLStjBNVgXCLW45g8stVhoMyO8=";
+  };
+
+  vendorHash = "sha256-lcgLEj6NELZS0LoakbuektO4epieY7ctl8ya1JnXim8=";
+
+  subPackages = [ "." ];
+
+  preInstallCheck = "make test";
+
+  meta = {
+    description = "Less verbose and more shell friendly Terraform";
+    mainProgram = "tf";
+    homepage = "https://github.com/dex4er/tf";
+    changelog = "https://github.com/dex4er/tf/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Tenzer ];
+  };
+})
