From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubectl-oidc-login: drop duplicate package
Date: Sun, 12 Apr 2026 12:17:09 +0000
Message-ID: <509250.patch.acd6583f2604@nixpkgs.nixlore.dev>
In-Reply-To: <509250@nixpkgs.nixlore.dev>
References: <509250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509250/commits/acd6583f2604234c8e941fbbd0c56e1afe8cb1f1
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ku/kubectl-oidc-login/package.nix | 46 -------------------
 1 file changed, 46 deletions(-)
 delete mode 100644 pkgs/by-name/ku/kubectl-oidc-login/package.nix

diff --git a/pkgs/by-name/ku/kubectl-oidc-login/package.nix b/pkgs/by-name/ku/kubectl-oidc-login/package.nix
deleted file mode 100644
index 5d4f1e4b8bd0..000000000000
--- a/pkgs/by-name/ku/kubectl-oidc-login/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-  versionCheckHook,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "kubectl-oidc-login";
-  version = "1.36.0";
-
-  src = fetchFromGitHub {
-    owner = "int128";
-    repo = "kubelogin";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-v6kNz75+xRQHfTfBKpKaNZodQzZNmJiF+WX0wJfGZ2M=";
-  };
-
-  vendorHash = "sha256-f9Umpdlb6m38J05CanNJktS1T31SBSy1T1rOCzBUYkQ=";
-
-  ldflags = [
-    "-X main.version=${finalAttrs.version}"
-  ];
-
-  # Rename output binary to kubectl-<plugin-name> so kubectl recognizes it on $PATH.
-  postInstall = ''
-    mv $out/bin/{kubelogin,${finalAttrs.meta.mainProgram}}
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Kubernetes kubelogin plugin to add OpenID Connect authentication to kubectl. Run \"kubectl oidc-login ...\"";
-    # Quirk: we have to write "oidc_login" instead of "oidc-login"
-    # (at least on Mac "aarch64-darwin" and "x86_64_linux"), otherwise calling
-    # "kubectl oidc-login <subcommand>" fails that it can't find the underlying plugin in $PATH.
-    mainProgram = "kubectl-oidc_login";
-    homepage = "https://github.com/int128/kubelogin";
-    changelog = "https://github.com/int128/kubelogin/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.malteneuss ];
-  };
-})
