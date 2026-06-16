From: "bitSheriff" <root@bitsheriff.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-today: init at 0.1.7
Date: Tue, 16 Jun 2026 08:21:14 +0000
Message-ID: <532229.patch.14bec770ed3c@nixpkgs.nixlore.dev>
In-Reply-To: <532229@nixpkgs.nixlore.dev>
References: <532229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532229/commits/14bec770ed3cbf697cd5835f1b9585374837b3d8
X-GitHub-Login: bitSheriff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-today/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-today/package.nix

diff --git a/pkgs/by-name/gi/git-today/package.nix b/pkgs/by-name/gi/git-today/package.nix
new file mode 100644
index 000000000000..3400b784bdb7
--- /dev/null
+++ b/pkgs/by-name/gi/git-today/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  zlib,
+  libgit2,
+  apple-sdk,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "git-today";
+  version = "0.1.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bitSheriff";
+    repo = "git-today";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jvXhIGyqlQjgZN/Gx/2vsvk1U3SDpypn0mBYumNCOow=";
+  };
+
+  cargoHash = "sha256-cnGyig8X9OgWFHR9pCIl4NdfjmGTQLWsXoNxEa92H50=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    openssl
+    zlib
+    libgit2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ];
+
+  env.LIBGIT2_SYS_USE_PKG_CONFIG = 1;
+
+  meta = {
+    description = "A tool to recap your daily git work";
+    homepage = "https://github.com/bitSheriff/git-today";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bitSheriff ];
+    mainProgram = "git-today";
+  };
+})
