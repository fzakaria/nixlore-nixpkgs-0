From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogogadget: init at 0.1.0
Date: Mon, 01 Dec 2025 04:39:52 +0000
Message-ID: <466733.patch.ca4808c65569@nixpkgs.nixlore.dev>
In-Reply-To: <466733@nixpkgs.nixlore.dev>
References: <466733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466733/commits/ca4808c65569b9a69d10e1cf147721eaa2e187c7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/VigilantSys/GoGoGadget

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/go/gogogadget/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/go/gogogadget/package.nix

diff --git a/pkgs/by-name/go/gogogadget/package.nix b/pkgs/by-name/go/gogogadget/package.nix
new file mode 100644
index 000000000000..7d43be91105b
--- /dev/null
+++ b/pkgs/by-name/go/gogogadget/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gogogadget";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "VigilantSys";
+    repo = "GoGoGadget";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dghHtaLvXQwLWdFgvEZmUaXWq1VrD1R7oQuygEYlcjA=";
+  };
+
+  vendorHash = "sha256-Eq2W6I0WySfjspDVey+vjOLCsAe9zfdCDFXUZmBYjik=";
+
+  ldflags = [
+    "-s"
+  ];
+
+  # no version flag or tests
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Single binary collection of tools useful for penetration testers and system administrators";
+    homepage = "https://github.com/VigilantSys/GoGoGadget";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "gogogadget";
+  };
+})
