From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] connect-go-v2-migrate: init at 2.0.0
Date: Fri, 09 Oct 2026 08:58:53 +0000
Message-ID: <572060.patch.c48eed6a15d8@nixpkgs.nixlore.dev>
In-Reply-To: <572060@nixpkgs.nixlore.dev>
References: <572060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572060/commits/c48eed6a15d83a66bbe7ee149d7a2bc7658c89ce
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/connect-go-v2-migrate/package.nix      | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/co/connect-go-v2-migrate/package.nix

diff --git a/pkgs/by-name/co/connect-go-v2-migrate/package.nix b/pkgs/by-name/co/connect-go-v2-migrate/package.nix
new file mode 100644
index 000000000000..9ac935e52111
--- /dev/null
+++ b/pkgs/by-name/co/connect-go-v2-migrate/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "connect-go-v2-migrate";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "connectrpc";
+    repo = "connect-go";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LN28z4jxLem0w0qavQ62kZuPELBqr+0pMKsdR5aS+Hs=";
+  };
+  modRoot = "cmd/connect-go-v2-migrate";
+
+  vendorHash = "sha256-pESK+Z6JrlSWjgPtkBnW6sAspvPhPj3HRzPERGT++EE=";
+
+  # tests require networking to grab remote go dependencies
+  doCheck = false;
+
+  meta = {
+    description = "Migration tool for Connect V2";
+    mainProgram = "connect-go-v2-migrate";
+    homepage = "https://github.com/connectrpc/connect-go/blob/${finalAttrs.src.tag}/docs/v2-migration.md";
+    changelog = "https://github.com/connectrpc/connect-go/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      kilimnik
+      jk
+    ];
+  };
+})
