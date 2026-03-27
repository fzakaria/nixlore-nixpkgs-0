From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryelang: init at 0.2.5
Date: Fri, 27 Mar 2026 12:27:37 +0000
Message-ID: <504080.patch.64daf6a33256@nixpkgs.nixlore.dev>
In-Reply-To: <504080@nixpkgs.nixlore.dev>
References: <504080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504080/commits/64daf6a33256ea4155b4825c2cb5fb92461e969f
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryelang/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ry/ryelang/package.nix

diff --git a/pkgs/by-name/ry/ryelang/package.nix b/pkgs/by-name/ry/ryelang/package.nix
new file mode 100644
index 000000000000..bd30877dd6dd
--- /dev/null
+++ b/pkgs/by-name/ry/ryelang/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ryelang";
+  version = "0.2.5";
+
+  src = fetchFromGitHub {
+    owner = "refaktor";
+    repo = "rye";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6H5PsgORZmSlMDkjqeN/DOhRL/dUWCZ5+kCkVnR6nXA=";
+  };
+
+  vendorHash = "sha256-Jy0250Iv3eif3JMiyjdFv+uInEV5Z2HpOi6hL2/kgKI=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "github.com/refaktor/rye/runner.Version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "High-level, dynamic programming language inspired by Rebol, Factor, Linux shells, and Go";
+    homepage = "https://ryelang.org/";
+    changelog = "https://github.com/refaktor/rye/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ amadejkastelic ];
+    mainProgram = "rye";
+  };
+})
