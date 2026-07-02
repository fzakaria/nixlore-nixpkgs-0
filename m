From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revanity-go: init at 0-unstable-2026-03-30
Date: Thu, 02 Jul 2026 12:54:28 +0000
Message-ID: <537793.patch.1d546d0b19b8@nixpkgs.nixlore.dev>
In-Reply-To: <537793@nixpkgs.nixlore.dev>
References: <537793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537793/commits/1d546d0b19b8bab997d76b04f011be033182dcde
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revanity-go/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/re/revanity-go/package.nix

diff --git a/pkgs/by-name/re/revanity-go/package.nix b/pkgs/by-name/re/revanity-go/package.nix
new file mode 100644
index 000000000000..97b0a99ac505
--- /dev/null
+++ b/pkgs/by-name/re/revanity-go/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libsodium,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "revanity-go";
+  version = "0-unstable-2026-03-30";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ratspeak";
+    repo = "revanity-go";
+    rev = "0689c73bdc95fe14957f67075891cc6653f3568c";
+    hash = "sha256-utf9YcVCdWj78oDGxRSvTXRRXnUPLMypk77yBdOI24c=";
+  };
+
+  vendorHash = null;
+
+  buildInputs = [
+    libsodium
+  ];
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Go implementation of Revanity, a Reticulum/LXMF vanity address generator";
+    homepage = "https://github.com/ratspeak/revanity-go";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "revanity-go";
+  };
+})
