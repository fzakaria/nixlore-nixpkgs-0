From: "MatheusBrunheroto" <matheus.brunheroto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gorace: init at 1.0.0
Date: Mon, 12 Oct 2026 03:22:04 +0000
Message-ID: <573055.patch.5aee0d88279f@nixpkgs.nixlore.dev>
In-Reply-To: <573055@nixpkgs.nixlore.dev>
References: <573055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573055/commits/5aee0d88279fc6ba0289e092860257e16a912a26
X-GitHub-Login: MatheusBrunheroto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gorace/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/go/gorace/package.nix

diff --git a/pkgs/by-name/go/gorace/package.nix b/pkgs/by-name/go/gorace/package.nix
new file mode 100644
index 000000000000..3c0441e7b49d
--- /dev/null
+++ b/pkgs/by-name/go/gorace/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gorace";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/MatheusBrunheroto/gorace/releases/download/v${finalAttrs.version}/gorace-${finalAttrs.version}.tar.gz";
+    hash = "sha256-9Nc4CDi5qneBaYIUjvhXiFc+KCM5ZrFW/2XBNXQ/FZc=";
+  };
+
+  vendorHash = "sha256-uy8/F8FW2cqte7O7KS1x89Jy3uEdiyGz41h1emyQ72E=";
+
+  env.CGO_ENABLED = 0;
+  subPackages = [ "." ];
+
+  postInstall = ''
+    install -Dm644 README.md "$out/share/doc/gorace/README.md"
+    install -Dm644 assets/help.txt "$out/share/doc/gorace/help.txt"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    "$out/bin/gorace" --help > help.txt
+    grep -F 'GORACE(1)' help.txt
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "HTTP race condition testing tool";
+    homepage = "https://github.com/MatheusBrunheroto/gorace";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "gorace";
+    maintainers = with lib.maintainers; [ matheusbrunheroto ];
+  };
+})
