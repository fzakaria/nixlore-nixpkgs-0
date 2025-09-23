From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotip: init at 0.5.0
Date: Tue, 23 Sep 2025 01:52:51 +0000
Message-ID: <443880.rc2370808073@nixpkgs.nixlore.dev>
In-Reply-To: <443880.patch.6c7a5931b7d0@nixpkgs.nixlore.dev>
References: <443880@nixpkgs.nixlore.dev> <443880.patch.6c7a5931b7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443880#discussion_r2370808073
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotip/package.nix b/pkgs/by-name/go/gotip/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];

I don't think this works atm. How about

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
```
