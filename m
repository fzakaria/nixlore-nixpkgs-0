From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoclaw: add picoclaw-launcher frontend
Date: Mon, 22 Jun 2026 12:13:17 +0000
Message-ID: <534211.rc3452084189@nixpkgs.nixlore.dev>
In-Reply-To: <534211.patch.82e2f3b1774a@nixpkgs.nixlore.dev>
References: <534211@nixpkgs.nixlore.dev> <534211.patch.82e2f3b1774a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534211#discussion_r3452084189
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoclaw/package.nix b/pkgs/by-name/pi/picoclaw/package.nix
> @@ -49,6 +60,11 @@ buildGoModule (finalAttrs: {
>      in
>      [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
>  
> +  passthru = {
> +    frontend = callPackage ./frontend.nix { picoclaw = finalAttrs; };

```suggestion
    frontend = callPackage ./frontend.nix { picoclaw = finalAttrs.finalPackage; };
```
