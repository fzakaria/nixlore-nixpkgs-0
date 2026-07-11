From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deluge: No module named pkg_resources
Date: Sat, 11 Jul 2026 15:03:07 +0000
Message-ID: <540545.c4946981159@nixpkgs.nixlore.dev>
In-Reply-To: <540545@nixpkgs.nixlore.dev>
References: <540545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540545#issuecomment-4946981159
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, ultimately upstream needs to fix things. For now I've just been downgrading setuptools for deluge as a workaround:

```
diff --git a/deluge.nix b/deluge.nix
index 725bf8b..8adc173 100644
--- a/deluge.nix
+++ b/deluge.nix
@@ -27,6 +27,20 @@ let
 
   ip = "${pkgs.iproute2}/bin/ip";
 
+  setuptoolsWithPkgResources = pkgs.python3Packages.setuptools.overridePythonAttrs (o: rec {
+    version = "80.9.0";
+    src = pkgs.fetchFromGitHub {
+      owner = "pypa";
+      repo = "setuptools";
+      tag = "v${version}";
+      hash = "sha256-wueVQsV0ja/iPFRK7OKV27FQ7hYKF8cP3WH5wJeIXnI=";
+    };
+    patches = [ ];
+    postPatch = ''
+      sed -i "/coherent.licensed/d" pyproject.toml
+    '';
+  });
+
   # AirVPN's .conf needs Address lifted onto the iface manually; the rest goes
   # through `wg-quick strip` to `wg setconf`.
   wgUp = pkgs.writeShellApplication {
@@ -209,6 +223,12 @@ in
       # auth.py patched to accept Authelia's forward-auth Remote-User header.
       package = pkgs.deluge-2_x.overrideAttrs (old: {
         patches = (old.patches or [ ]) ++ [ ./deluge-trusted-header-auth.patch ];
+        # deluge 2.2.0 still imports pkg_resources, removed in setuptools 81;
+        # swap in the last release that ships it.
+        propagatedBuildInputs =
+          map
+            (p: if (p.pname or "") == "setuptools" then setuptoolsWithPkgResources else p)
+            (old.propagatedBuildInputs or [ ]);
       });
       declarative = true;
       openFirewall = false;
```
