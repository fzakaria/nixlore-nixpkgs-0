From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ckb: init at 0.202.0
Date: Mon, 04 Aug 2025 08:06:27 +0000
Message-ID: <430842.rc2250734391@nixpkgs.nixlore.dev>
In-Reply-To: <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
References: <430842@nixpkgs.nixlore.dev> <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430842#discussion_r2250734391
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ck/ckb/package.nix b/pkgs/by-name/ck/ckb/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = ckb;
> +      command = "ckb --version";
> +      version = "ckb ${ckb.version}";
> +    };
> +  };

```suggestion
  doInstallCheck = true; 
  nativeInstallCheckInputs = [ versionCheckHook ];
```
A bit more convenient, because it's involved in the build process
