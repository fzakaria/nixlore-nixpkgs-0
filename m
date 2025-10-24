From: "Matt Field" <matt@mild.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.kubectl-aliases: init at unstable-2025-05-11
Date: Fri, 24 Oct 2025 12:39:35 +0000
Message-ID: <455224.patch.e5a6e1ddb679@nixpkgs.nixlore.dev>
In-Reply-To: <455224@nixpkgs.nixlore.dev>
References: <455224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455224/commits/e5a6e1ddb679878d136b2a52fc1def847023d8cc
X-GitHub-Login: mattfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix         |  3 ++-
 pkgs/shells/fish/plugins/kubectl-aliases.nix | 28 ++++++++++++++++++++
 2 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/shells/fish/plugins/kubectl-aliases.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 0620be997416..15ac98f5a20f 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -3,7 +3,6 @@
   newScope,
   config,
 }:
-
 lib.makeScope newScope (
   self:
   with self;
@@ -65,6 +64,8 @@ lib.makeScope newScope (
 
     hydro = callPackage ./hydro.nix { };
 
+    kubectl-aliases = callPackage ./kubectl-aliases.nix { };
+
     macos = callPackage ./macos.nix { };
 
     nvm = callPackage ./nvm.nix { };
diff --git a/pkgs/shells/fish/plugins/kubectl-aliases.nix b/pkgs/shells/fish/plugins/kubectl-aliases.nix
new file mode 100644
index 000000000000..daf55eba3d3a
--- /dev/null
+++ b/pkgs/shells/fish/plugins/kubectl-aliases.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "kubectl-aliases";
+  version = "unstable-2025-05-11";
+
+  src = fetchFromGitHub {
+    owner = "ahmetb";
+    repo = "kubectl-aliases";
+    rev = "7549fa45bbde7499b927c74cae13bfb9169c9497";
+    hash = "sha256-NkprSk55aRVHiq9JXduQl6AGZv5pBLHznRToOdm9OUw=";
+  };
+
+  postInstall = ''
+    mkdir -p $out/share/fish/vendor_conf.d/
+    cp .kubectl_aliases.fish $out/share/fish/vendor_conf.d/
+  '';
+
+  meta = {
+    description = "Programmatically generated handy kubectl aliases.";
+    homepage = "https://github.com/ahmetb/kubectl-aliases";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mattfield ];
+  };
+}
