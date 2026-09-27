From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cycle: init at 0.1.0
Date: Sun, 27 Sep 2026 16:26:42 +0000
Message-ID: <567549.patch.f745bc24b460@nixpkgs.nixlore.dev>
In-Reply-To: <567549@nixpkgs.nixlore.dev>
References: <567549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567549/commits/f745bc24b460ea1c7d076c3d14bb024cf7e4c9d6
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thedenisnikulin/cycle

Assisted-by: nix-init
---
 pkgs/by-name/cy/cycle/package.nix | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/cy/cycle/package.nix

diff --git a/pkgs/by-name/cy/cycle/package.nix b/pkgs/by-name/cy/cycle/package.nix
new file mode 100644
index 000000000000..4fef22104a73
--- /dev/null
+++ b/pkgs/by-name/cy/cycle/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cycle";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "thedenisnikulin";
+    repo = "cycle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pQo2Tr/RZPjn5TcKxrk7r+NHbcAZzqza9JQhMdGrKTc=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Toggle / increment / decrement whatever comes in on stdin";
+    homepage = "https://github.com/thedenisnikulin/cycle";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "cycle";
+  };
+})
