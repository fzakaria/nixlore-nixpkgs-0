From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trustedcoin: init at 0.8.7
Date: Thu, 22 Oct 2026 22:03:38 +0000
Message-ID: <577548.patch.bf58ccd9305a@nixpkgs.nixlore.dev>
In-Reply-To: <577548@nixpkgs.nixlore.dev>
References: <577548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577548/commits/bf58ccd9305afda085248bba55855c76ad2b4613
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trustedcoin/package.nix | 53 +++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/tr/trustedcoin/package.nix

diff --git a/pkgs/by-name/tr/trustedcoin/package.nix b/pkgs/by-name/tr/trustedcoin/package.nix
new file mode 100644
index 000000000000..4682c6fc5ff6
--- /dev/null
+++ b/pkgs/by-name/tr/trustedcoin/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "trustedcoin";
+  version = "0.8.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nbd-wtf";
+    repo = "trustedcoin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mi+sri+N/EFXGm5JwNIAV+oXS0joOY5vef8FrKPmn7A=";
+  };
+
+  vendorHash = "sha256-fW+EoNPC0mH8C06Q6GXNwFdzE7oQT+qd+B7hGGml+hc=";
+
+  # Not needed on any particular platform; trustedcoin has no cgo code. Matches
+  # upstream's Makefile and gives a static binary without glibc in its closure.
+  env.CGO_ENABLED = 0;
+
+  # Drop the Go symbol table and DWARF info (~0.7 MB smaller), which the
+  # default strip -S in fixupPhase leaves in place.
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # main_test.go spawns ./trustedcoin and speaks the plugin JSON-RPC over stdio
+  preCheck = ''
+    ln -s "$GOPATH/bin/trustedcoin" .
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Core Lightning plugin that replaces bitcoind with trusted public explorers";
+    homepage = "https://github.com/nbd-wtf/trustedcoin";
+    changelog = "https://github.com/nbd-wtf/trustedcoin/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      prusnak
+      seberm
+    ];
+    mainProgram = "trustedcoin";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
