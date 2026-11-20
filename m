From: "yunfachi" <git@ynf.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nix-secrets: init at 0.6.2
Date: Fri, 20 Nov 2026 23:13:00 +0000
Message-ID: <591061.patch.8489a89e86fd@nixpkgs.nixlore.dev>
In-Reply-To: <591061@nixpkgs.nixlore.dev>
References: <591061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591061/commits/8489a89e86fd6cf6909111fb16d4237d7421eaa8
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-secrets/package.nix | 53 +++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-secrets/package.nix

diff --git a/pkgs/by-name/ni/nix-secrets/package.nix b/pkgs/by-name/ni/nix-secrets/package.nix
new file mode 100644
index 000000000000..a1d3fcbd1125
--- /dev/null
+++ b/pkgs/by-name/ni/nix-secrets/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  makeBinaryWrapper,
+  symlinkJoin,
+  callPackage,
+  nix-secrets-unwrapped,
+  nixBuildCommand ? null,
+  # TODO: https://github.com/unnamed-systems/nix-secrets/issues/40
+  age,
+  extraPackages ? [ age ],
+}:
+let
+  wrapperArgs =
+    lib.optionals (extraPackages != [ ]) [
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath extraPackages)
+    ]
+    ++ lib.optionals (nixBuildCommand != null) [
+      "--set-default"
+      "NIX_SECRETS_NIX_BUILD_COMMAND"
+      nixBuildCommand
+    ];
+in
+symlinkJoin {
+  pname = "nix-secrets";
+  inherit (nix-secrets-unwrapped) version;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  paths = [ nix-secrets-unwrapped ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = lib.optionalString (wrapperArgs != [ ]) ''
+    wrapProgram "$out/bin/${nix-secrets-unwrapped.meta.mainProgram}" ${lib.escapeShellArgs wrapperArgs}
+  '';
+
+  passthru.unwrapped = nix-secrets-unwrapped;
+
+  meta = {
+    # Manually inherit fields to keep `meta.position` pointing to this file.
+    inherit (nix-secrets-unwrapped.meta)
+      description
+      homepage
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+}
