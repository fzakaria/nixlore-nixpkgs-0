From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Thu, 07 Aug 2025 15:10:24 +0000
Message-ID: <431127.rc2260629771@nixpkgs.nixlore.dev>
In-Reply-To: <431127.rc2260254504@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.rc2260254504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2260629771
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  postInstall = ''
> +    mv $out/usr/local/* $out
> +    rm -rf $out/usr
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {

```
pkgs/by-name/go/go-jsonnet/package.nix
28:  passthru.tests.version = testers.testVersion {
29-    package = finalAttrs.finalPackage;
30-    version = "v${finalAttrs.version}";
31-  };
```
