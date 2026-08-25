From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-hook: fix substitution of null runtime
Date: Tue, 25 Aug 2026 14:35:09 +0000
Message-ID: <556420.c5412005045@nixpkgs.nixlore.dev>
In-Reply-To: <556420@nixpkgs.nixlore.dev>
References: <556420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556420#issuecomment-5412005045
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came up in staging-next: https://github.com/NixOS/nixpkgs/pull/554614#issuecomment-5405748901

c82ff0ab02ecd25cd9f43fb10d9418f260983736 changed the substitution to use `--subst-var dotnetRuntime`, which will break when it tries to substitute null:

```
substituteStream() in derivation dotnet-hook: ERROR: variable $dotnetRuntime is unset
```
