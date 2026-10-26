From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] promxy: init at 0.0.97
Date: Mon, 26 Oct 2026 13:49:31 +0000
Message-ID: <579222.patch.cadcc66b57d7@nixpkgs.nixlore.dev>
In-Reply-To: <579222@nixpkgs.nixlore.dev>
References: <579222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579222/commits/cadcc66b57d7e1cf04ee854c343c0d5bf44b103d
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/promxy/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pr/promxy/package.nix

diff --git a/pkgs/by-name/pr/promxy/package.nix b/pkgs/by-name/pr/promxy/package.nix
new file mode 100644
index 000000000000..58a136bb7959
--- /dev/null
+++ b/pkgs/by-name/pr/promxy/package.nix
@@ -0,0 +1,39 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "promxy";
+  version = "0.0.97";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jacksontj";
+    repo = "promxy";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Zg27L3O4/AN/FxsERYzSGvAWsp7fNAbcxeZdRuh0fOE=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [
+    "cmd/promxy"
+  ];
+
+  tags = [
+    "builtinassets"
+    "netgo"
+  ];
+
+  meta = {
+    description = "Aggregating proxy to enable HA prometheus";
+    homepage = "https://github.com/jacksontj/promxy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
