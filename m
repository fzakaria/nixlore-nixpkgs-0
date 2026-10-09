From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protontricks: disable test requiring unprivileged user namespaces
Date: Fri, 09 Oct 2026 00:25:11 +0000
Message-ID: <571929.patch.d2992b16e34a@nixpkgs.nixlore.dev>
In-Reply-To: <571929@nixpkgs.nixlore.dev>
References: <571929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571929/commits/d2992b16e34a67b85fcd58df93510ec170d396af
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test causes build failures in some environments, such as GitHub
Actions workflow runners (Ubuntu 24.04).

The test runs ldconfig through steam-run, which uses bubblewrap.
bubblewrap requires unprivileged user namespaces, which means this fails
in some environments with hardened kernels or restrictive distros.
---
 pkgs/by-name/pr/protontricks/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/protontricks/package.nix b/pkgs/by-name/pr/protontricks/package.nix
index 228e6477c699..fdd8383fe85f 100644
--- a/pkgs/by-name/pr/protontricks/package.nix
+++ b/pkgs/by-name/pr/protontricks/package.nix
@@ -80,6 +80,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rm "$out/bin/protontricks-desktop-install"
   '';
 
+  disabledTests = [
+    # Executes ldconfig via steam-run, which relies on bubblewrap.
+    # bubblewrap requires unprivileged user namespaces, which means this fails in some environments
+    # with hardened kernels or restrictive distros, such as GitHub Actions (Ubuntu 24.04).
+    "test_get_runtime_library_paths"
+  ];
+
   pythonImportsCheck = [ "protontricks" ];
 
   passthru.updateScript = nix-update-script { };
