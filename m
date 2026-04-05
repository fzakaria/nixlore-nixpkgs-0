From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnparser: init at 1.14.2
Date: Sun, 05 Apr 2026 04:47:49 +0000
Message-ID: <506869.patch.5e9b494b809c@nixpkgs.nixlore.dev>
In-Reply-To: <506869@nixpkgs.nixlore.dev>
References: <506869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506869/commits/5e9b494b809cbc2e901eb8914c788043bfc346a4
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Attila Oláh <attila@dorn.haus>
---
 pkgs/by-name/gn/gnparser/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnparser/package.nix

diff --git a/pkgs/by-name/gn/gnparser/package.nix b/pkgs/by-name/gn/gnparser/package.nix
new file mode 100644
index 000000000000..dc65fd3346f0
--- /dev/null
+++ b/pkgs/by-name/gn/gnparser/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gnparser";
+  version = "1.14.2";
+
+  src = fetchFromGitHub {
+    owner = "gnames";
+    repo = "gnparser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QqBg0BUbP8p1sqVRVSny0oqBIc4wY0jX8VlivOPn2bg=";
+  };
+
+  vendorHash = "sha256-Oitse5Te35Cs8Ub7ueDw60JM5p8FOsyMsZif8OQQ+uE=";
+
+  subPackages = [ "gnparser" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/gnames/gnparser/ent/version.Version=${finalAttrs.version}"
+  ];
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage man/gnparser.1
+  '';
+  meta = {
+    description = "Parser for scientific names";
+    homepage = "https://github.com/gnames/gnparser";
+    changelog = "https://github.com/gnames/gnparser/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "gnparser";
+    maintainers = with lib.maintainers; [ attila ];
+  };
+})
