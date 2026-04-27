From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbao: patch to allow in-store plugin binaries
Date: Mon, 27 Apr 2026 02:21:35 +0000
Message-ID: <513848.patch.3c0198e57366@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848/commits/3c0198e57366b60bd942f6c0031db65d5cf857bf
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openbao/openbao-plugin-path-validation.patch  | 15 +++++++++++++++
 pkgs/by-name/op/openbao/package.nix               |  4 ++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/op/openbao/openbao-plugin-path-validation.patch

diff --git a/pkgs/by-name/op/openbao/openbao-plugin-path-validation.patch b/pkgs/by-name/op/openbao/openbao-plugin-path-validation.patch
new file mode 100644
index 000000000000..047d5daec2e3
--- /dev/null
+++ b/pkgs/by-name/op/openbao/openbao-plugin-path-validation.patch
@@ -0,0 +1,15 @@
+diff --git a/vault/plugin_catalog.go b/vault/plugin_catalog.go
+index 4d22cb2355..d7ad6b2064 100644
+--- a/vault/plugin_catalog.go
++++ b/vault/plugin_catalog.go
+@@ -1101,7 +1101,9 @@ func (c *PluginCatalog) setInternal(ctx context.Context, name string, pluginType
+ 		}
+ 	case false:
+ 		if symAbs != c.directory {
+-			return nil, errors.New("cannot execute files outside of configured plugin directory")
++			if !strings.HasPrefix(symAbs, "/nix/store/") {
++				return nil, errors.New("cannot execute files outside of configured plugin directory")
++			}
+ 		}
+ 	}
+ 
diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index 224c4117a7ea..c8ae353bf46d 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -27,6 +27,10 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
+  patches = [
+    ./openbao-plugin-path-validation.patch
+  ];
+
   subPackages = [ "." ];
 
   tags = lib.optional withHsm "hsm" ++ lib.optional withUi "ui";
