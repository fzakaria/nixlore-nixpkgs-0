From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] resholve: fix finalAttrs compatibility
Date: Tue, 12 May 2026 09:22:23 +0000
Message-ID: <518513.rc3225217692@nixpkgs.nixlore.dev>
In-Reply-To: <518513.patch.2ced86238bcd@nixpkgs.nixlore.dev>
References: <518513@nixpkgs.nixlore.dev> <518513.patch.2ced86238bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518513#discussion_r3225217692
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -219,54 +219,61 @@ rec {
> [...]
> +        postResholve ? "",
> +        ...
> +      }@args:
> +      {
> +        pname = "${pname}-unresholved";
> +        passthru = passthru // {
> +          # needed to resholve in outer drv
> +          inherit pname postResholve solutions;

```suggestion
          inherit postResholved solutions;
```

`passthru.pname` shadows the direct passing `pname`.
