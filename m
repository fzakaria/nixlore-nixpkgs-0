From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Fri, 27 Feb 2026 10:05:33 +0000
Message-ID: <491903.rc2863540286@nixpkgs.nixlore.dev>
In-Reply-To: <491903.rc2843493333@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev> <491903.rc2843493333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903#discussion_r2863540286
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icinga2-agent/package.nix b/pkgs/by-name/ic/icinga2-agent/package.nix
> @@ -0,0 +1,8 @@
> +{ icinga2 }:

i don't think the api of overrides is something we should have stability guarantees for
at least not on unstable
and as you said icinga2-agent can still be overridden with
```nix
icinga2-agent.override { 
  icinga2 = icinga2.override {
    withMysql = true;
  };
}
```
Which I agree is not optimal, but we can't keep all the overrides in `all-packages.nix`.
