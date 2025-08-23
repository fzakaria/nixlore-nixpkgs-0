From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acorns: init at 1.2.2
Date: Sat, 23 Aug 2025 17:34:39 +0000
Message-ID: <436248.patch.9963ac552186@nixpkgs.nixlore.dev>
In-Reply-To: <436248@nixpkgs.nixlore.dev>
References: <436248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436248/commits/9963ac5521861c31cbac3bcd7975b891530bde6d
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acorns/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ac/acorns/package.nix

diff --git a/pkgs/by-name/ac/acorns/package.nix b/pkgs/by-name/ac/acorns/package.nix
new file mode 100644
index 000000000000..5fdc747c3f4c
--- /dev/null
+++ b/pkgs/by-name/ac/acorns/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "acorns";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "redhat-documentation";
+    repo = "acorns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TqLfEiq4FYrc88aJK047n+pjMNkz7/H9AQZ6wxb1dI0=";
+  };
+
+  cargoHash = "sha256-q+XDKVNH1FLggfHlThck3yGDyFL9N7vHlj5cxPCnkdU=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Generate an AsciiDoc release notes document from tracking tickets";
+    homepage = "https://redhat-documentation.github.io/acorns/";
+    downloadPage = "https://github.com/redhat-documentation/acorns";
+    changelog = "https://github.com/redhat-documentation/acorns/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "acorns";
+  };
+})
