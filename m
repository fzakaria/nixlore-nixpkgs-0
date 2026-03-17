From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Tue, 17 Mar 2026 17:32:45 +0000
Message-ID: <450093.c4076744721@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#issuecomment-4076744721
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, to summarize, I think we'd want a:

```nix
let
  useNewRoot = lib.versionAtLeast config.system.stateVersion "26.05";
  root = if useNewRoot then "/var/lib/seerr" else "/var/lib/jellyseerr";
in {}
```

and `mkRenamedOptionModule` and a `warnAlias` entry?
