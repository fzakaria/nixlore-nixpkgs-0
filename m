From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Fri, 08 May 2026 10:19:24 +0000
Message-ID: <508784.c4405637454@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4405637454
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's what I'm getting with nix-prefetch-url:
> 
> ```shell
> ❯ nix hash convert --hash-algo sha256 --to sri $(nix-prefetch-url "https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz") 
> path is '/nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz'
> sha256-cRsy0Pw5UWkFy3IlSNsyQbmpJBTgIj9zDBuj1nReHEM=
> ```

So that still isn't fully reproducible? I get another hash for that (the one currently in the PR):

```shell
❯  nix hash convert --hash-algo sha256 --to sri $(nix-prefetch-url "https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz")
path is '/nix/store/j3s37ndwgjpsgm3gl3l9rlns3cxd1nd9-agent.tar.gz'
sha256-aNbAGeDBICDYigVjPgNTivAearFA6CJ9Oi32M9wQbf4=
```

I get the same hash for the`id_`, `if_`, or no suffix URLs.
