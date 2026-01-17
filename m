From: "ni5arga" <git@nisarga.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stock-tui: init at 0.1.0
Date: Sat, 17 Jan 2026 04:33:51 +0000
Message-ID: <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
In-Reply-To: <480913@nixpkgs.nixlore.dev>
References: <480913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480913/commits/b64ef425347b7af2e40d87518942649af20cc164
X-GitHub-Login: ni5arga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stock-tui/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/st/stock-tui/package.nix

diff --git a/pkgs/by-name/st/stock-tui/package.nix b/pkgs/by-name/st/stock-tui/package.nix
new file mode 100644
index 000000000000..e5a376505058
--- /dev/null
+++ b/pkgs/by-name/st/stock-tui/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "stock-tui";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ni5arga";
+    repo = "stock-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5k24fBG0ZBr2JhVf30IGjLky087j203hZGEvtSzwUqQ=";
+  };
+
+  subPackages = [ "cmd/stock-tui" ];
+
+  vendorHash = "sha256-Use54AVRMZ9xYx8tQpcRN3th+MufuER3lCJ+JVPpYRU=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-based stock and cryptocurrency price tracker";
+    homepage = "https://github.com/ni5arga/stock-tui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ni5arga ];
+    mainProgram = "stock-tui";
+  };
+})
