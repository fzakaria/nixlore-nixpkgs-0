From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/neo4j: add ssl.policies.<name>.enable
Date: Fri, 31 Jul 2026 18:57:13 +0000
Message-ID: <451958.rc3692722286@nixpkgs.nixlore.dev>
In-Reply-To: <451958.patch.17234a81c728@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev> <451958.patch.17234a81c728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958#discussion_r3692722286
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -467,6 +468,8 @@ in
>              }:
>              {
>                options = {
> +                enable = lib.mkEnableOption "this policy";

I believe this is a breaking change, as it will disable everyone's policies. Maybe you could make it opt-out instead of opt-in?


```suggestion
                enable = lib.mkEnableOption "this policy" // {
                  default = true;
                };
```

EDIT: I should've probably read the comments above more closely, I assume that's what was being talked about. If this used to work and silently broke due to a Neo4j update requiring all rules to explicitly set the `enable` option, and it's been that way for a year, it might be fine. However, i still think opt-out would be better module UX.
