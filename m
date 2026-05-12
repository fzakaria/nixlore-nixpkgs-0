From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: fix finalAttrs compatibility
Date: Tue, 12 May 2026 16:42:21 +0000
Message-ID: <519440.rc3228225198@nixpkgs.nixlore.dev>
In-Reply-To: <519440.patch.62e94043881a@nixpkgs.nixlore.dev>
References: <519440@nixpkgs.nixlore.dev> <519440.patch.62e94043881a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519440#discussion_r3228225198
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -219,50 +219,54 @@ rec {
> [...]
> +        inherit (unresholved) version;
>          buildInputs = [ resholve ];
>          disallowedReferences = [ resholve ];
>  
> -        # retain a reference to the base
>          passthru = unresholved.passthru // {
> +          # retain a reference to the base
>            unresholved = unresholved;

If we want to keep people ftom referencing `solutions` and `postResholve` (as mentioned in the previous PR), we can exclude them from both `passthru` and `passthru.unresholved.passthru`.

(I dont have strong opinions  whether to expose them. You could ignorethis suggestion if you want to expose them.)

```suggestion
         passthru =
           removeAttrs unresholved.passthru [
            "postResholve"
            "solutions"
           ]
           // {
            # retain a reference to the base
             unresholved = unresholved.overrideAttrs (previousAttrs: {
                passthru = removeAttrs previousAttrs.passthru [
                  "postResholve"
                  "solutions"
                ];
              });
```
