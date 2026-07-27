From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 13:04:41 +0000
Message-ID: <502310.rc3657319779@nixpkgs.nixlore.dev>
In-Reply-To: <502310.rc3655490752@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.rc3655490752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3657319779
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -386,6 +386,20 @@ in
>              fi
>            done
>  
> +          ${lib.toShellVar "capabilities" (lib.mapAttrs (n: v: v.capabilities) wrappers)}

On my machine, the program takes ~6.1 ms to run per invocation, so I don’t think the runtime cost of the duplication is much a concern even with 1,000 capabilities to check. Being able to attribute specifically is helpful to avoid the user having to hunt too much.
