From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsign: init at 0.7
Date: Sun, 27 Jul 2025 07:35:36 +0000
Message-ID: <428702.rc2233830109@nixpkgs.nixlore.dev>
In-Reply-To: <428702.patch.cfb99f1c895b@nixpkgs.nixlore.dev>
References: <428702@nixpkgs.nixlore.dev> <428702.patch.cfb99f1c895b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428702#discussion_r2233830109
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  doInstallCheck = true;
> +  postInstallCheck = ''
> +    stat "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}"
> +  '';

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```
This one's a bit more idiomatic across Nixpkgs
