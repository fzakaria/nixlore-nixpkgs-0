From: "Nika Krasnova" <nika@nikableh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bmfdec: init at 0-unstable-2023-04-16
Date: Sun, 31 May 2026 18:44:36 +0000
Message-ID: <526453.patch.27e1ee92ce0c@nixpkgs.nixlore.dev>
In-Reply-To: <526453@nixpkgs.nixlore.dev>
References: <526453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526453/commits/27e1ee92ce0cbf7df6a479ed1734fb7506805fae
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmfdec/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/bm/bmfdec/package.nix

diff --git a/pkgs/by-name/bm/bmfdec/package.nix b/pkgs/by-name/bm/bmfdec/package.nix
new file mode 100644
index 000000000000..026cae5516af
--- /dev/null
+++ b/pkgs/by-name/bm/bmfdec/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bmfdec";
+  version = "0-unstable-2023-04-16";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "pali";
+    repo = "bmfdec";
+    rev = "c7b72f6ece126a8f686d66402009a14cb032a769";
+    hash = "sha256-6qQS6SpLiRzCt02RyGYZUDjt/CNp8DoCH/RG89GX/dE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 -t $out/bin bmfdec bmfparse bmf2mof
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Decompile binary MOF file (BMF) from WMI buffer";
+    homepage = "https://github.com/pali/bmfdec";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.nikableh ];
+  };
+})
