From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Sat, 17 Jan 2026 01:05:01 +0000
Message-ID: <453502.rc2700489340@nixpkgs.nixlore.dev>
In-Reply-To: <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r2700489340
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti-edge-tunnel/package.nix b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    protobufc
> +    zlib
> +  ];
> +
> +  propagatedBuildInputs = [
> +    systemd # For the resolvectl command at runtime
> +  ];
> +

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "version";
```

Maybe we can add a `versionCheckHook` here to "test" the binary and check the version output.
