From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 28 Feb 2026 15:06:30 +0000
Message-ID: <487944.rc2867550548@nixpkgs.nixlore.dev>
In-Reply-To: <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev> <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944#discussion_r2867550548
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -23,10 +42,42 @@ let
> [...]
> +                            value = if eval.success then eval.value else null;
> +                          }
> +                        ) platforms
> +                      );
> +                    in
> +                    {
> +                      name = x;
> +                      value = (builtins.tryEval outPaths).value or null;

The `or null` will never trigger here. `value` is always present on a tryEval result, it defaults to `value = false` when `success = false`.

If you want to return null for unsuccessful evals, you need to check `.success`:


```suggestion
                      value =
                        let
                          result = builtins.tryEval outPaths;
                        in
                        if result.success then result.value else null;
```
(You'd probably merge that let binding into your existing let block, of course.)
