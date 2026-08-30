From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] k3s: enable structuredAttrs for all versions
Date: Sun, 30 Aug 2026 19:44:16 +0000
Message-ID: <558147.patch.34a13c1a3be1@nixpkgs.nixlore.dev>
In-Reply-To: <558147@nixpkgs.nixlore.dev>
References: <558147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558147/commits/34a13c1a3be160c0ce1eee4e3fe17cae4bc9de7a
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/builder.nix | 1 +
 pkgs/applications/networking/cluster/k3s/default.nix | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index c6c5f758dfc8..9ca056a19d54 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -377,6 +377,7 @@ buildGoModule (finalAttrs: {
   pname = "k3s";
   version = k3sVersion;
   pos = builtins.unsafeGetAttrPos "k3sVersion" attrs;
+  __structuredAttrs = true;
 
   tags = [
     "libsqlite3"
diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index 5722b7d8dd99..5a772f320760 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -21,7 +21,6 @@ in
   };
 
   k3s_1_36 = (common (import ./1_36/versions.nix) extraArgs).overrideAttrs {
-    __structuredAttrs = true;
     patches = [ ./go_runc_require.patch ];
   };
 }
