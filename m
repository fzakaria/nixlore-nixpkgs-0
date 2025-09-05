From: "Max Thomson" <git@mnt.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flux-build: init at 3.0.10
Date: Fri, 05 Sep 2025 00:37:32 +0000
Message-ID: <440282.patch.95d4c6bc0b9b@nixpkgs.nixlore.dev>
In-Reply-To: <440282@nixpkgs.nixlore.dev>
References: <440282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440282/commits/95d4c6bc0b9baf044bc9dff10830c519c8afe093
X-GitHub-Login: MNThomson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/fl/flux-build/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/fl/flux-build/package.nix

diff --git a/pkgs/by-name/fl/flux-build/package.nix b/pkgs/by-name/fl/flux-build/package.nix
new file mode 100644
index 000000000000..ec9940a227e2
--- /dev/null
+++ b/pkgs/by-name/fl/flux-build/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "flux-build";
+  version = "3.0.10";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DoodleScheduling";
+    repo = "flux-build";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ToQVm69XqJgRahunUXjNnIiieqSV8TzgFdtFJktz5/g=";
+  };
+
+  vendorHash = "sha256-kVi/VVVPTblDvCjvnsKxfqYELBahHmzTlW74ktdZC7k=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Build and test kustomize overlays with Flux HelmRelease templating";
+    homepage = "https://github.com/DoodleScheduling/flux-build";
+    license = lib.licenses.asl20;
+    changelog = "https://github.com/DoodleScheduling/flux-build/releases/tag/v${finalAttrs.version}";
+    mainProgram = "flux-build";
+    maintainers = with lib.maintainers; [ MNThomson ];
+    platforms = lib.platforms.unix;
+  };
+})
