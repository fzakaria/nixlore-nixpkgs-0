From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopodder: init at 1.2.1
Date: Fri, 03 Jul 2026 08:37:49 +0000
Message-ID: <537614.rc3518584345@nixpkgs.nixlore.dev>
In-Reply-To: <537614.patch.94b29b15e747@nixpkgs.nixlore.dev>
References: <537614@nixpkgs.nixlore.dev> <537614.patch.94b29b15e747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537614#discussion_r3518584345
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  env.CGO_ENABLED = 0;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  doInstallCheck = true;

```suggestion
  doInstallCheck = true;
  
  __darwinAllowLocalNetworking = true;
```
Otherwise, it fails with:
```
--- FAIL: TestRun_StartsAndShutdown (0.10s)
    server_test.go:220: failed to connect to server: Get "http://127.0.0.1:19876/api/2/devices/test.json": dial tcp 127.0.0.1:19876: connect: operation not permitted
```
