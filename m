From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatus-cli: init at 1.0.0
Date: Wed, 26 Nov 2025 09:21:15 +0000
Message-ID: <465193.patch.f24c50f608ca@nixpkgs.nixlore.dev>
In-Reply-To: <465193@nixpkgs.nixlore.dev>
References: <465193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465193/commits/f24c50f608ca9396ef64afbaf3e742af1845d522
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/ga/gatus-cli/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ga/gatus-cli/package.nix

diff --git a/pkgs/by-name/ga/gatus-cli/package.nix b/pkgs/by-name/ga/gatus-cli/package.nix
new file mode 100644
index 000000000000..ff8cced6dc62
--- /dev/null
+++ b/pkgs/by-name/ga/gatus-cli/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gatus-cli";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "TwiN";
+    repo = "gatus-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0acFtEIZCZMXDpYVW26u6DDwymKNJ1l9urNMgFlVXrU=";
+  };
+
+  vendorHash = "sha256-LNcGNPupeyztuq5hpyDt/tIxMEI/yemhFhJHsh3ZzOU=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Client for Gatus, an automated developer-oriented status page";
+    homepage = "https://github.com/TwiN/gatus-cli";
+    changelog = "https://github.com/TwiN/gatus-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.giorgiga ];
+    mainProgram = "gatus-cli";
+  };
+})
