From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hare-lsp: init at 0.2.1
Date: Sat, 26 Sep 2026 14:43:05 +0000
Message-ID: <567177.patch.7d7d39e6c717@nixpkgs.nixlore.dev>
In-Reply-To: <567177@nixpkgs.nixlore.dev>
References: <567177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567177/commits/7d7d39e6c717511df3151e39ed90c0a933a9de73
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hare-lsp/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ha/hare-lsp/package.nix

diff --git a/pkgs/by-name/ha/hare-lsp/package.nix b/pkgs/by-name/ha/hare-lsp/package.nix
new file mode 100644
index 000000000000..9b2934e0d424
--- /dev/null
+++ b/pkgs/by-name/ha/hare-lsp/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  fetchFromSourcehut,
+  hareHook,
+  hareThirdParty,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare-lsp";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromSourcehut {
+    owner = "~whynothugo";
+    repo = "hare-lsp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-uXH/T6JOA9cBFcLhCwY0mf4AA/VSrtVEiKfpAiVq2Ik=";
+  };
+
+  nativeBuildInputs = [
+    hareHook
+    hareThirdParty.hare-json
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Language server implementation for Hare";
+    homepage = "https://git.sr.ht/~whynothugo/hare-lsp";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.linux;
+    mainProgram = "hare-lsp";
+  };
+})
