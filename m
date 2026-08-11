From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: make it possible to use `impureEnvVars` for username and token
Date: Tue, 11 Aug 2026 13:06:29 +0000
Message-ID: <491792.c5253568297@nixpkgs.nixlore.dev>
In-Reply-To: <491792@nixpkgs.nixlore.dev>
References: <491792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491792#issuecomment-5253568297
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can't you make a factorio module?

I don't think it makes much sense for this to have a Factorio-specific module, as this is a function used by a few different fetchers already (e.g., `fetchItchIo`, `fetchgit` and many more). There also already exists an option for this under `nix.envVars`, but I found that one not suitable for secrets, but if you don't care about that, you can use it like this:

```nix
{
  nix.envVars = {
    # Token and Username can be found on https://www.factorio.com/profile
    NIX_FACTORIO_USERNAME = "my_factorio_username";
    NIX_FACTORIO_TOKEN = "my_factorio_token";
  };
}
```
