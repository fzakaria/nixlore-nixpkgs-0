From: "Jocelyn Thode" <jocelyn@thode.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] score-compose: Init at 0.36.6
Date: Wed, 08 Apr 2026 11:21:47 +0000
Message-ID: <507863.patch.5f11e6bbdf93@nixpkgs.nixlore.dev>
In-Reply-To: <507863@nixpkgs.nixlore.dev>
References: <507863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507863/commits/5f11e6bbdf935a5658ed1ea6f957e4ada0f69291
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/score-compose/package.nix | 39 +++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/sc/score-compose/package.nix

diff --git a/pkgs/by-name/sc/score-compose/package.nix b/pkgs/by-name/sc/score-compose/package.nix
new file mode 100644
index 000000000000..2e9fbd8786e2
--- /dev/null
+++ b/pkgs/by-name/sc/score-compose/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGo126Module,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGo126Module (finalAttrs: {
+  pname = "score-compose";
+  version = "0.36.6";
+
+  src = fetchFromGitHub {
+    owner = "score-spec";
+    repo = "score-compose";
+    tag = finalAttrs.version;
+    hash = "sha256-SCmFA1SgebDSzx/bWuxwwdq1zCE8VdSXk+TigPpjAkU=";
+  };
+
+  vendorHash = "sha256-OT5jqaVlEMDUyhFliXXdlN36LUll3K3fc1r47977aT8=";
+
+  subPackages = [ "cmd/score-compose" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/score-spec/score-compose/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "CLI to generate Docker Compose manifests from Score specs";
+    homepage = "https://github.com/score-spec/score-compose";
+    changelog = "https://github.com/score-spec/score-compose/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "score-compose";
+    maintainers = with lib.maintainers; [ jocelynthode ];
+  };
+
+  passthru.updateScript = nix-update-script { };
+})
