From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Sat, 09 Aug 2025 06:11:34 +0000
Message-ID: <432031.rc2264544562@nixpkgs.nixlore.dev>
In-Reply-To: <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r2264544562
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    installShellCompletion --cmd flytectl \
> +      --bash <($out/bin/flytectl completion bash) \
> +      --fish <($out/bin/flytectl completion fish) \
> +      --zsh <($out/bin/flytectl completion zsh)
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = flytectl;

thanks to `finalAttrs`, you can do this trick

```suggestion
    package = finalAttrs.finalPackage;
```
