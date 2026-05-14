From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gothub: init at 0-unstable-2026-10-14
Date: Thu, 14 May 2026 04:27:15 +0000
Message-ID: <520005.patch.b7fa0283865b@nixpkgs.nixlore.dev>
In-Reply-To: <520005@nixpkgs.nixlore.dev>
References: <520005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520005/commits/b7fa0283865bb1cd7ff21933c04426709759ed37
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/go/gothub/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/go/gothub/package.nix

diff --git a/pkgs/by-name/go/gothub/package.nix b/pkgs/by-name/go/gothub/package.nix
new file mode 100644
index 000000000000..cbd3d0566313
--- /dev/null
+++ b/pkgs/by-name/go/gothub/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromCodeberg,
+  makeWrapper,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gothub";
+  version = "0-unstable-2026-10-14";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "gothub";
+    repo = "gothub";
+    rev = "1cd6bb46a45beac9dd8124aa82bd2e8d411d2962";
+    hash = "sha256-7EKklEM9N1BUo8uYrGuzh0yelBebtkE6Lg8PGRFrmVQ=";
+  };
+
+  vendorHash = "sha256-r1SvuSOu3isxdkh2oeIJDUyCXekDBSYKOqzdQz89Fxg=";
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X codeberg.org/gothub/gothub/utils.Branch=master"
+  ];
+
+  postInstall = ''
+    install -d $out/share/gothub
+    cp -r views public $out/share/gothub/
+
+    wrapProgram $out/bin/gothub \
+      --chdir "$out/share/gothub" \
+      --set-default GOTHUB_SETUP_COMPLETE true
+  '';
+
+  meta = {
+    description = "Alternative privacy-friendly frontend for GitHub";
+    longDescription = ''
+      GotHub is a lightweight, JavaScript-free frontend for GitHub that keeps
+      requests to GitHub server-side.
+    '';
+    homepage = "https://codeberg.org/gothub/gothub";
+    changelog = "https://codeberg.org/gothub/gothub/compare/a54bf8c21760edad18f2b07d40090df75382eccb...${finalAttrs.src.rev}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "gothub";
+  };
+})
