From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-freeze: init at 0.2.2
Date: Sat, 25 Oct 2025 21:25:25 +0000
Message-ID: <455648.patch.adaa749c2e01@nixpkgs.nixlore.dev>
In-Reply-To: <455648@nixpkgs.nixlore.dev>
References: <455648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455648/commits/adaa749c2e01db6d7e1b1d775cd5c8da687f04bf
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: adam <me@adamperkowski.dev>
---
 pkgs/by-name/go/go-freeze/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/go/go-freeze/package.nix

diff --git a/pkgs/by-name/go/go-freeze/package.nix b/pkgs/by-name/go/go-freeze/package.nix
new file mode 100644
index 000000000000..802df30c11eb
--- /dev/null
+++ b/pkgs/by-name/go/go-freeze/package.nix
@@ -0,0 +1,32 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "go-freeze";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "charmbracelet";
+    repo = "freeze";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1zc62m1uS8Bl6x54SG2///PWfiKbZood6VBibbsFX7I=";
+  };
+
+  vendorHash = "sha256-BEMVjPexJ3Y4ScXURu7lbbmrrehc6B09kfr03b/SPg8=";
+
+  postInstall = ''
+    ## Avoid conflicting with `pkgs.freeze`
+    mv $out/bin/{freeze,go-freeze}
+  '';
+
+  meta = {
+    homepage = "https://github.com/charmbracelet/freeze";
+    description = "Generate images of code and terminal output";
+    license = lib.licenses.mit;
+    changelog = "https://github.com/charmbracelet/freeze/releases/tag/v${finalAttrs.version}";
+    mainProgram = finalAttrs.pname;
+    maintainers = with lib.maintainers; [ S0AndS0 ];
+  };
+})
