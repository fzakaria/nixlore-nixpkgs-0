From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-cli: init at 0.11.1
Date: Mon, 29 Jun 2026 10:09:06 +0000
Message-ID: <535157.rc3490893489@nixpkgs.nixlore.dev>
In-Reply-To: <535157.patch.2b35ffed0abc@nixpkgs.nixlore.dev>
References: <535157@nixpkgs.nixlore.dev> <535157.patch.2b35ffed0abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535157#discussion_r3490893489
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-cli/package.nix b/pkgs/by-name/ko/kotlin-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    # Override kotlin toolchain launcher JVM.
> +    makeWrapper $out/share/kotlin-cli/bin/launcher.sh $out/bin/kotlin \
> +      --set KOTLIN_CLI_JAVA_HOME "${jdk25.home}"
> +
> +    runHook postInstall
> +  '';
> +

Adding a [`passthru.updateScript`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) would ease updating in the future. Something like this should work (while adding `nix-update-script` to inputs):

```nix
passthru.updateScript = nix-update-script {
  extraArgs = [
    "--url=https://github.com/JetBrains/kotlin-toolchain"
  ];
};
```
