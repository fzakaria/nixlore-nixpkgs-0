From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: run upstream test suite
Date: Tue, 31 Mar 2026 23:46:35 +0000
Message-ID: <502025.rc3019012116@nixpkgs.nixlore.dev>
In-Reply-To: <502025.rc3016681303@nixpkgs.nixlore.dev>
References: <502025@nixpkgs.nixlore.dev> <502025.rc3016681303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502025#discussion_r3019012116
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keto/package.nix b/pkgs/by-name/ke/keto/package.nix
> @@ -32,10 +33,29 @@ buildGoModule {
> [...]
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    # https://github.com/ory/keto/blob/be24ba30ae7e5614fa677e3bcfc1dd6c109251f0/DEVELOP.md?plain=1#L70
> +    go test -short -tags sqlite ./...
> +    runHook postCheck
> +  '';

unfortunately, I tried using standard checkPhase as such:

```
diff --git a/pkgs/by-name/ke/keto/package.nix b/pkgs/by-name/ke/keto/package.nix
index 3cea78f46b93..caea16b91e85 100644
--- a/pkgs/by-name/ke/keto/package.nix
+++ b/pkgs/by-name/ke/keto/package.nix
@@ -45,12 +45,10 @@ buildGoModule {
     export version='v${version}'
   '';

-  checkPhase = ''
-    runHook preCheck
-    # https://github.com/ory/keto/blob/be24ba30ae7e5614fa677e3bcfc1dd6c109251f0/DEVELOP.md?plain=1#L70
-    go test -short -tags sqlite ./...
-    runHook postCheck
-  '';
+  checkFlags = [
+    "-short"
+    "-tags sqlite"
+  ];
```

But it does not run the tests:

```
# nix-build -A keto
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this derivation will be built:
  /nix/store/6adj87ymsnx472j8pz6dg0bn0dwn8ll7-keto-25.4.0.drv
building '/nix/store/6adj87ymsnx472j8pz6dg0bn0dwn8ll7-keto-25.4.0.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/5wbp98kx3rx8xdqzj6qgw4v34mvm3hjx-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./.
Running phase: checkPhase
?       github.com/ory/keto     [no test files]
Running phase: installPhase
Running phase: fixupPhase
...
```
