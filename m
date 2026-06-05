From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vi-sql: init at 0.1.4
Date: Fri, 05 Jun 2026 07:30:41 +0000
Message-ID: <528257.patch.ebb569442daa@nixpkgs.nixlore.dev>
In-Reply-To: <528257@nixpkgs.nixlore.dev>
References: <528257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528257/commits/ebb569442daa447c2476bad95ec9ed596a28052f
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vi-sql/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/vi/vi-sql/package.nix

diff --git a/pkgs/by-name/vi/vi-sql/package.nix b/pkgs/by-name/vi/vi-sql/package.nix
new file mode 100644
index 000000000000..a763c9b62aaa
--- /dev/null
+++ b/pkgs/by-name/vi/vi-sql/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "vi-sql";
+  version = "0.1.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kopecmaciej";
+    repo = "vi-sql";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-At3ERFuTyfkhzi12xiLd4XrmyMfgaG5hnvXbEVh6ZKA=";
+  };
+
+  vendorHash = "sha256-sMaX1lfBK6SYxQ79Tz5c++Lfe31uCzksH4sR/4ga5pM=";
+
+  ldflags = [
+    "-s"
+    "-X=github.com/kopecmaciej/vi-sql/internal/build.Version=${finalAttrs.src.tag}"
+  ];
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal UI for SQL databases";
+    homepage = "https://vi-sql.com/";
+    downloadPage = "https://github.com/kopecmaciej/vi-sql";
+    changelog = "https://github.com/kopecmaciej/vi-sql/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "vi-sql";
+  };
+})
