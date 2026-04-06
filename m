From: "Zach Thieme" <zach@techsage.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pike-md: init at 1.8.1
Date: Mon, 06 Apr 2026 03:30:25 +0000
Message-ID: <507161.patch.7fb7ca8532a9@nixpkgs.nixlore.dev>
In-Reply-To: <507161@nixpkgs.nixlore.dev>
References: <507161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507161/commits/7fb7ca8532a91215113b4486a9ec6fe070519a46
X-GitHub-Login: zachthieme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Task extraction tool that scans markdown files for checkboxes and tagged items.
Named pike-md to avoid conflict with the Pike programming language package.

https://github.com/zachthieme/pike
---
 pkgs/by-name/pi/pike-md/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pi/pike-md/package.nix

diff --git a/pkgs/by-name/pi/pike-md/package.nix b/pkgs/by-name/pi/pike-md/package.nix
new file mode 100644
index 000000000000..d6f6b6a99c6b
--- /dev/null
+++ b/pkgs/by-name/pi/pike-md/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pike-md";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    owner = "zachthieme";
+    repo = "pike";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YGYmsbpmDBN0rYlUi7Xrpf+bCW0B9criOaFbazPQe94=";
+  };
+
+  vendorHash = "sha256-tN+9O4Z1Gtm1AwHTgjM3jJNk4jAhdlb6oOwdaGYpM6o=";
+
+  subPackages = [ "cmd/pike" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/pike $out/bin/pike-md
+  '';
+
+  meta = {
+    description = "Task extraction tool that scans markdown files for checkboxes and tagged items";
+    homepage = "https://github.com/zachthieme/pike";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "pike-md";
+  };
+})
