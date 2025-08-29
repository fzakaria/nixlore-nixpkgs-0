From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] jjui: 0.8.8 -> 0.9.2
Date: Fri, 29 Aug 2025 10:06:13 +0000
Message-ID: <438161.rc2309754506@nixpkgs.nixlore.dev>
In-Reply-To: <438161.patch.d7cf0cf78efb@nixpkgs.nixlore.dev>
References: <438161@nixpkgs.nixlore.dev> <438161.patch.d7cf0cf78efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438161#discussion_r2309754506
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
> @@ -6,13 +6,13 @@
> [...]
>      owner = "idursun";
>      repo = "jjui";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-5gDEcwS14Hur/Mw/vALPU+EVC5BJxdgjFbpzz1kcSKM=";
> +    hash = "sha256-8jLQ9KLMMz4y7pXA9wlHbGN4cxRAYVPy6oRKLHCU4SM=";
>    };
>  
>    vendorHash = "sha256-YlOK+NvyH/3uvvFcCZixv2+Y2m26TP8+ohUSdl3ppro=";

The `vendorHard` should be updated to the `master` hash.
```nix
  vendorHash = "sha256-2rlfR5HLFJyLVSRiUGTCwQDFWRBt4jmL6sdZcq7blaE=";

```

And the derivation should be updated with the missing attributes:
```nix
  ldflags = [ "-X main.Version=${finalAttrs.version}" ];

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "-version";

```
