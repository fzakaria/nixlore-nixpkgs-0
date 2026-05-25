From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fvs2: init at 0.1.5
Date: Mon, 25 May 2026 21:48:41 +0000
Message-ID: <524212.patch.1713d3aa03a1@nixpkgs.nixlore.dev>
In-Reply-To: <524212@nixpkgs.nixlore.dev>
References: <524212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524212/commits/1713d3aa03a1cea8eb10e37d51f303588141a833
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac41d890a9f8d37a3fbf0685abd24d89abb30d0d)
---
 pkgs/by-name/fv/fvs2/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/fv/fvs2/package.nix

diff --git a/pkgs/by-name/fv/fvs2/package.nix b/pkgs/by-name/fv/fvs2/package.nix
new file mode 100644
index 000000000000..2a2e310332d0
--- /dev/null
+++ b/pkgs/by-name/fv/fvs2/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+let
+  core = fetchFromGitHub {
+    owner = "fvs-lab";
+    repo = "core";
+    tag = "v0.0.1";
+    hash = "sha256-IBNNa5LGjtPNWhI0PC0NX8rK8z2LnfzOpKpDE1TZQhw=";
+  };
+in
+buildGoModule (finalAttrs: {
+  pname = "fvs2";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "fvs-lab";
+    repo = "fvs2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YFtHWtkAPxHT2BqJyyKpPPwkrYyDoFEHq76mNPczJjI=";
+  };
+
+  vendorHash = "sha256-onx9DxaDcNwDWXfSNSugOG9WoLG918b2A1KJIaeQNpI=";
+
+  preBuild = ''
+    cp -r ${core} ../core
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Standalone CLI for FVS v2";
+    homepage = "https://github.com/fvs-lab/fvs2";
+    license = lib.licenses.mit;
+    mainProgram = "fvs2";
+    maintainers = [ lib.maintainers.Gliczy ];
+    platforms = lib.platforms.linux;
+  };
+})
