From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Mon, 23 Mar 2026 06:28:31 +0000
Message-ID: <502320.rc2973127331@nixpkgs.nixlore.dev>
In-Reply-To: <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r2973127331
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  buildAttrs = {
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      mkdir -p $out/share/java
> +      cp bazel-out/k8-fastbuild/bin/tinkey_deploy.jar $out/share/java
> +      makeWrapper ${jre}/bin/java $out/bin/tinkey \
> +        --add-flags "-cp $out/share/java/tinkey_deploy.jar com.google.crypto.tink.tinkey.Tinkey"

```suggestion
      runHook preInstall

      install -Dm644 bazel-out/k8-fastbuild/bin/tinkey_deploy.jar \
        --target-directory="$out"/share/java

      makeWrapper ${lib.getExe' jre_minimal "java"} $out/bin/tinkey \
        --add-flags "-cp $out/share/java/tinkey_deploy.jar com.google.crypto.tink.tinkey.Tinkey"

      runHook postInstall
```
