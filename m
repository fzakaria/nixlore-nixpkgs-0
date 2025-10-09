From: "Adam Perkowski" <adas1per@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitget: init at 0.0.2
Date: Thu, 09 Oct 2025 22:37:35 +0000
Message-ID: <450474.patch.6a92e489f852@nixpkgs.nixlore.dev>
In-Reply-To: <450474@nixpkgs.nixlore.dev>
References: <450474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450474/commits/6a92e489f85299d0177658a1a256401966543364
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sebaguardian <sebaguardian@users.noreply.github.com>
Signed-off-by: Adam Perkowski <adas1per@protonmail.com>
---
 pkgs/by-name/ki/kitget/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ki/kitget/package.nix

diff --git a/pkgs/by-name/ki/kitget/package.nix b/pkgs/by-name/ki/kitget/package.nix
new file mode 100644
index 000000000000..cfa57151f633
--- /dev/null
+++ b/pkgs/by-name/ki/kitget/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kitget";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "adamperkowski";
+    repo = "kitget";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i26nu5SkcPhqwh+/bw1rz7h8K2u+hhSsOGiLj3sF1RQ=";
+  };
+
+  cargoHash = "sha256-KARJV8SdbNa4tUuwyyfrLKdsj9fPF10MpL9hDGOQLm4=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  # the project doesn't implement any tests
+  doCheck = false;
+
+  meta = {
+    description = "Display and customize cat images in your terminal";
+    homepage = "https://github.com/adamperkowski/kitget";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ adamperkowski ];
+    mainProgram = "kitget";
+    platforms = lib.platforms.linux;
+  };
+})
