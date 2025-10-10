From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.hpqtypes: fix passing libpq as lib
Date: Fri, 10 Oct 2025 11:24:51 +0000
Message-ID: <450594.c3389494997@nixpkgs.nixlore.dev>
In-Reply-To: <450594@nixpkgs.nixlore.dev>
References: <450594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450594#issuecomment-3389494997
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stuff is marked broken on darwin, because `postgresqlTestHook` is broken there.

Other packages have something like this in their pipe:

```
    (dontCheckIf pkgs.postgresqlTestHook.meta.broken)
```

Let's add that here and see whether that makes stuff work for darwin as well?
