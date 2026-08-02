From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: regenerate authorized_principals on startup
Date: Sun, 02 Aug 2026 17:14:19 +0000
Message-ID: <547487.rc3699840159@nixpkgs.nixlore.dev>
In-Reply-To: <547487.r4839268975@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev> <547487.r4839268975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487#discussion_r3699840159
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
> @@ -21,6 +21,37 @@ let
>  
>    metricSecret = "fakesecret";
>  
> +  # Helper that logs in as `test` and registers an SSH certificate
> +  # principal via the web UI form (no REST API exists for principals).
> +  # Forgejo uses Go 1.25's header-based CSRF (Sec-Fetch-Site/Origin), which
> +  # plain curl satisfies trivially (no Origin/SFS header => allowed), so no
> +  # token scraping is needed — just a session cookie jar.

```suggestion
```
this mostly describes a path not taken rather than describing what the helper does. someone reading these three curls on their own wouldn't have questioned them, but they'll certainly question why they warranted five lines of comment.

plus an explanation of what's happening already exists at the call site
