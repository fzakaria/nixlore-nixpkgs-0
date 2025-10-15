From: "philippschuetz" <mail@philippschuetz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kobweb-cli: init at 0.9.21
Date: Wed, 15 Oct 2025 10:22:09 +0000
Message-ID: <452209.patch.3d74df9128eb@nixpkgs.nixlore.dev>
In-Reply-To: <452209@nixpkgs.nixlore.dev>
References: <452209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452209/commits/3d74df9128ebae02abdc8027d0be1f914e9b85c0
X-GitHub-Login: philippschuetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kobweb-cli/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ko/kobweb-cli/package.nix

diff --git a/pkgs/by-name/ko/kobweb-cli/package.nix b/pkgs/by-name/ko/kobweb-cli/package.nix
new file mode 100644
index 000000000000..d0f21f3d1f3e
--- /dev/null
+++ b/pkgs/by-name/ko/kobweb-cli/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  jdk17,
+}:
+stdenv.mkDerivation rec {
+  pname = "kobweb-cli";
+  version = "0.9.21";
+
+  src = builtins.fetchurl {
+    url = "https://github.com/varabyte/kobweb-cli/releases/download/v${version}/kobweb-${version}.tar";
+    sha256 = "sha256:0wy7jqzafr9w2d8l52ykqr5ify6xj029j7z3wv38sqc6zr7fvskp";
+  };
+
+  unpackPhase = ''
+    tar -xf $src "kobweb-${version}"
+    mv "kobweb-${version}" source
+  '';
+
+  nativeBuildInputs = [makeWrapper];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r source/* $out/
+    chmod +x $out/bin/kobweb
+    wrapProgram $out/bin/kobweb \
+      --prefix PATH : ${jdk17}/bin
+  '';
+
+  meta = {
+    homepage = "https://github.com/varabyte/kobweb-cli";
+    changelog = "https://github.com/varabyte/kobweb-cli/releases/tag/v${version}";
+    description = "The CLI binary that drives the interactive Kobweb experience.";
+    mainProgram = "kobweb";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      philippschuetz
+    ];
+  };
+}
