From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-secret-bridge: init at 0.1.0
Date: Wed, 13 May 2026 15:44:07 +0000
Message-ID: <519627.rc3235579893@nixpkgs.nixlore.dev>
In-Reply-To: <519627.patch.c438390efaf5@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev> <519627.patch.c438390efaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627#discussion_r3235579893
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-secret-bridge/package.nix b/pkgs/by-name/ni/nix-secret-bridge/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  postInstall = ''
> +    wrapProgram "$out/bin/nix-secret-bridge" \
> +      --prefix PATH : ${lib.makeBinPath [ sops ]}
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
A narrower scope is preferred; please move `lib` to only be used where necessary. See #371862.
