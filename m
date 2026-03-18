From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xprin: init at 0.2.0
Date: Wed, 18 Mar 2026 10:51:01 +0000
Message-ID: <500985.patch.aa286def5daf@nixpkgs.nixlore.dev>
In-Reply-To: <500985@nixpkgs.nixlore.dev>
References: <500985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500985/commits/aa286def5dafebe4b4f1518bb957883352b57d7d
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xprin/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/xp/xprin/package.nix

diff --git a/pkgs/by-name/xp/xprin/package.nix b/pkgs/by-name/xp/xprin/package.nix
new file mode 100644
index 000000000000..4935d1e2b3b9
--- /dev/null
+++ b/pkgs/by-name/xp/xprin/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "xprin";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "crossplane-contrib";
+    repo = "xprin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5qRPzrMAW7gw5fv5rgR9hOrZreeWXj/UFyMQAzpCA0s=";
+  };
+
+  vendorHash = "sha256-mFICxQ0WHPFxHJ5wmElqcRMOvExKWmX2XXCRQCWbXoI=";
+
+  subPackages = [
+    "cmd/xprin"
+    "cmd/xprin-helpers"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/crossplane-contrib/xprin/internal/version.version=v${finalAttrs.version}"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Crossplane testing framework for render and schema validation";
+    homepage = "https://github.com/crossplane-contrib/xprin";
+    changelog = "https://github.com/crossplane-contrib/xprin/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      LorenzBischof
+    ];
+    mainProgram = "xprin";
+  };
+})
