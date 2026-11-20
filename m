From: "Alessandro Chitarrini" <alessandro.chitarrini51@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swtch: init at 1.0.1
Date: Fri, 20 Nov 2026 12:01:24 +0000
Message-ID: <590832.patch.8f3ad2224e90@nixpkgs.nixlore.dev>
In-Reply-To: <590832@nixpkgs.nixlore.dev>
References: <590832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590832/commits/8f3ad2224e90e0197a2557f02219a994608175e0
X-GitHub-Login: chitvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swtch/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/sw/swtch/package.nix

diff --git a/pkgs/by-name/sw/swtch/package.nix b/pkgs/by-name/sw/swtch/package.nix
new file mode 100644
index 000000000000..f10939284a03
--- /dev/null
+++ b/pkgs/by-name/sw/swtch/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swtch";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "chitvs";
+    repo = "swtch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xngUGPIW3HYtYAym/Qit5FjccSlYUGyeBHAomd3Aii0=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Minimal terminal stopwatch";
+    homepage = "https://github.com/chitvs/swtch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chitvs ];
+    mainProgram = "swtch";
+    platforms = lib.platforms.unix;
+  };
+})
