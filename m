From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/neo4j: add ssl.policies.<name>.enable
Date: Fri, 31 Jul 2026 18:59:38 +0000
Message-ID: <451958.rc3692735695@nixpkgs.nixlore.dev>
In-Reply-To: <451958.patch.17234a81c728@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev> <451958.patch.17234a81c728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958#discussion_r3692735695
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix

Does it make a difference if the policy exists in a disabled state vs if it wasn't part of the config at all? Could we for example just exclude it altogether, and avoid the extra rendered config?


```suggestion
  '') (lib.filterAttrs (_: v: v.enable) cfg.ssl.policies);
```
