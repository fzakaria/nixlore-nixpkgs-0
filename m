From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 14:51:58 +0000
Message-ID: <503858.rc3001463916@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3000349616@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3000349616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3001463916
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -541,6 +659,21 @@ let
> [...]
> +          if isAttrs val && cond val then
> +            mapAttrs (n: v: recurse (path ++ [ n ]) v) val
> +          else if isList val && cond val then
> +            imap0 (i: v: recurse (path ++ [ (toString i) ]) v) val
> +          else
> +            f path val;
> +      in
> +      recurse [ ] set;

I actually wanted this to be an implementation detail. Do you mean I should put that in a let in inside the definition of the function instead?
