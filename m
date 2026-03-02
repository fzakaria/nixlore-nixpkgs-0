From: "Marek Skrobacki" <skrobul@skrobul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] understackctl: init at 0.0.2
Date: Mon, 02 Mar 2026 11:57:53 +0000
Message-ID: <495809.patch.72a98b56a39d@nixpkgs.nixlore.dev>
In-Reply-To: <495809@nixpkgs.nixlore.dev>
References: <495809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495809/commits/72a98b56a39dec820940ce230d18fd124d7e9ffc
X-GitHub-Login: skrobul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/understackctl/package.nix | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/un/understackctl/package.nix

diff --git a/pkgs/by-name/un/understackctl/package.nix b/pkgs/by-name/un/understackctl/package.nix
new file mode 100644
index 000000000000..330435dd92d9
--- /dev/null
+++ b/pkgs/by-name/un/understackctl/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "understackctl";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "rackerlabs";
+    repo = "understack";
+    rev = "understackctl/v${version}";
+    hash = "sha256-AFOTVYcZntQlgX94yrbTW26jcnRv+KT6y1FWRcMDm9g=";
+  };
+
+  sourceRoot = "${src.name}/go/understackctl";
+
+  vendorHash = "sha256-1mmt0sDzHuOyizZELRiP/KmSXuH3CNDLJpdLZ/kqqt0=";
+
+  # Tests require network access
+  doCheck = false;
+
+  meta = {
+    description = "CLI tool for managing UnderStack deployments";
+    homepage = "https://github.com/rackerlabs/understack";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ skrobul ];
+    mainProgram = "understackctl";
+  };
+}
