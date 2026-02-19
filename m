From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] super: init at 0.1.0
Date: Thu, 19 Feb 2026 22:53:46 +0000
Message-ID: <492288.patch.fab2c437aaed@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/fab2c437aaed5d10c24c848c7ca2b7ab6da33548
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/su/super/package.nix

diff --git a/pkgs/by-name/su/super/package.nix b/pkgs/by-name/su/super/package.nix
new file mode 100644
index 000000000000..24888acb0dc5
--- /dev/null
+++ b/pkgs/by-name/su/super/package.nix
@@ -0,0 +1,46 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  runCommand,
+  super,
+}:
+buildGoModule (finalAttrs: {
+  pname = "super";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "brimdata";
+    repo = "super";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wgduBXtLnvCTV/8JgCOeD8QutIqW5m9vCJZEbsxKxwY=";
+  };
+
+  vendorHash = "sha256-yGmQmxr2RzpOOwS7qpdBJysJpsgeWDNFBOws1FQQoM8=";
+
+  ldflags = [
+    "-s"
+    "-X"
+    "github.com/brimdata/super/cli.version=${finalAttrs.version}"
+  ];
+
+  subPackages = [
+    "cmd/super"
+  ];
+
+  passthru.tests = {
+    hello-world = runCommand "${finalAttrs.pname}-test" { } ''
+      echo \"'hello, world'\" | ${super}/bin/super -color=false -f=line - > $out
+      [ "$(cat $out)" = 'hello, world' ]
+    '';
+  };
+
+  meta = {
+    changelog = "https://github.com/brimdata/super/releases/tag/v${finalAttrs.version}";
+    description = "Analytics database that puts JSON and relational tables on equal footing";
+    homepage = "https://superdb.org";
+    license = lib.licenses.bsd3;
+    mainProgram = "super";
+    maintainers = with lib.maintainers; [ hythera ];
+  };
+})
