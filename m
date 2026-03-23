From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Mon, 23 Mar 2026 08:05:06 +0000
Message-ID: <502320.rc2973456689@nixpkgs.nixlore.dev>
In-Reply-To: <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r2973456689
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +         runHook preInstall
> +      install -Dm644 bazel-out/k8-fastbuild/bin/tinkey_deploy.jar \
> +        --target-directory="$out"/share/java
> +      makeWrapper ${lib.getExe' jre_minimal "java"} $out/bin/tinkey \
> +        --add-flags "-cp $out/share/java/tinkey_deploy.jar com.google.crypto.tink.tinkey.Tinkey"
> +      runHook postInstall
> +    '';
> +  };

```suggestion
  buildAttrs.installPhase = ''
    runHook preInstall

    install -Dm644 bazel-out/k8-fastbuild/bin/tinkey_deploy.jar \
      --target-directory="$out"/share/java

    makeWrapper ${lib.getExe' jre_minimal "java"} $out/bin/tinkey \
      --add-flags "-cp $out/share/java/tinkey_deploy.jar com.google.crypto.tink.tinkey.Tinkey"

    runHook postInstall
  '';
```

nitpick
