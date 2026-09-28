From: "Chaewoon Kang" <kchawoon@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubeschema: init at 0-unstable-2025-01-13
Date: Mon, 28 Sep 2026 06:00:06 +0000
Message-ID: <567746.patch.daea440b0500@nixpkgs.nixlore.dev>
In-Reply-To: <567746@nixpkgs.nixlore.dev>
References: <567746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567746/commits/daea440b0500d0254e48c9dc96a163f6ac616fa8
X-GitHub-Login: fudoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package kubeschema using buildGoModule.

Assisted-by: Codex (gpt-5.6-sol medium)
---
 pkgs/by-name/ku/kubeschema/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubeschema/package.nix

diff --git a/pkgs/by-name/ku/kubeschema/package.nix b/pkgs/by-name/ku/kubeschema/package.nix
new file mode 100644
index 000000000000..f7c1b8267933
--- /dev/null
+++ b/pkgs/by-name/ku/kubeschema/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  kubectl,
+}:
+buildGoModule (finalAttrs: {
+  pname = "kubeschema";
+  version = "0-unstable-2025-01-13";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "imroc";
+    repo = "kubeschema";
+    rev = "26fd3e32cf1ab1209425bc2adcb8f9f0c4d89d78";
+    hash = "sha256-YK9pRuwCEvHzTNn+I/kA7REr3BJJRxU6n4NL7Mq177k=";
+  };
+
+  vendorHash = "sha256-sBNNE6SgFx1NAz2B/hsNiUxYAyjFB4UvfKRnl9AxKpY=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/kubeschema \
+      --prefix PATH : ${lib.makeBinPath [ kubectl ]}
+  '';
+
+  meta = {
+    description = "Tool for dumping Kubernetes JSON schemas";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/imroc/kubeschema";
+    maintainers = with lib.maintainers; [
+      fudoge
+    ];
+    mainProgram = "kubeschema";
+  };
+})
