From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] go-licenses: provide unwrapped package
Date: Mon, 09 Nov 2026 16:52:03 +0000
Message-ID: <585575.patch.f1bc96682160@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/f1bc966821601c3e476239956202ef1c992b1eef
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../go/go-licenses-unwrapped/package.nix      | 52 ++++++++++++++++++
 pkgs/by-name/go/go-licenses/package.nix       | 53 ++++++-------------
 2 files changed, 67 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/go/go-licenses-unwrapped/package.nix

diff --git a/pkgs/by-name/go/go-licenses-unwrapped/package.nix b/pkgs/by-name/go/go-licenses-unwrapped/package.nix
new file mode 100644
index 000000000000..b62cd7fc33d0
--- /dev/null
+++ b/pkgs/by-name/go/go-licenses-unwrapped/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-licenses-unwrapped";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "go-licenses";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-byKuUf8XMyXjAHZUANaBVAc6c2Jz9mEEdRxAy69P2QM=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  vendorHash = "sha256-AYbx/DmYnbjJ2iqx34t/dUsthTjJ+YDvfxxCl/cJenI=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  subPackages = [ "." ];
+
+  allowGoReference = true;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd go-licenses \
+      --bash <("$out/bin/go-licenses" completion bash) \
+      --fish <("$out/bin/go-licenses" completion fish) \
+      --zsh  <("$out/bin/go-licenses" completion zsh)
+  '';
+
+  # Tests require internet connection
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/google/go-licenses/releases/tag/v${finalAttrs.version}";
+    description = "Reports on the licenses used by a Go package and its dependencies";
+    longDescription = "This package is unwrapped and should not be used if the `$GOROOT` environment variable is not set. See `pkgs.go-licenses` instead.";
+    mainProgram = "go-licenses";
+    homepage = "https://github.com/google/go-licenses";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Luflosi ];
+  };
+})
diff --git a/pkgs/by-name/go/go-licenses/package.nix b/pkgs/by-name/go/go-licenses/package.nix
index ff47e3c966a8..ce457c597bd8 100644
--- a/pkgs/by-name/go/go-licenses/package.nix
+++ b/pkgs/by-name/go/go-licenses/package.nix
@@ -1,56 +1,33 @@
 {
   lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
+  go-licenses-unwrapped,
   go,
-  installShellFiles,
   makeWrapper,
+  symlinkJoin,
 }:
-
-buildGoModule (finalAttrs: {
+symlinkJoin {
   pname = "go-licenses";
-  version = "2.0.1";
+  inherit (go-licenses-unwrapped) version;
 
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "go-licenses";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-byKuUf8XMyXjAHZUANaBVAc6c2Jz9mEEdRxAy69P2QM=";
-  };
+  paths = [
+    go-licenses-unwrapped
+  ];
 
-  vendorHash = "sha256-AYbx/DmYnbjJ2iqx34t/dUsthTjJ+YDvfxxCl/cJenI=";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   nativeBuildInputs = [
-    installShellFiles
     makeWrapper
   ];
 
-  subPackages = [ "." ];
-
-  allowGoReference = true;
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd go-licenses \
-      --bash <("$out/bin/go-licenses" completion bash) \
-      --fish <("$out/bin/go-licenses" completion fish) \
-      --zsh  <("$out/bin/go-licenses" completion zsh)
-
-    # workaround empty output when GOROOT differs from built environment
-    # see https://github.com/google/go-licenses/issues/149
+  postBuild = ''
+    rm $out/bin/go-licenses
+    cp ${lib.getExe go-licenses-unwrapped} $out/bin/go-licenses
     wrapProgram "$out/bin/go-licenses" \
       --set GOROOT '${go}/share/go'
   '';
 
-  # Tests require internet connection
-  doCheck = false;
-
-  meta = {
-    changelog = "https://github.com/google/go-licenses/releases/tag/v${finalAttrs.version}";
-    description = "Reports on the licenses used by a Go package and its dependencies";
-    mainProgram = "go-licenses";
-    homepage = "https://github.com/google/go-licenses";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ Luflosi ];
+  meta = go-licenses-unwrapped.meta // {
+    longDescription = "This package is wrapped so it will always find a valid `$GOROOT`. See [upstream issue #149](https://github.com/google/go-licenses/issues/149) for more information.";
   };
-})
+}
