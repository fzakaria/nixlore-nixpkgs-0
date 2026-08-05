From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plover: provide `wrapPloverExes` and `withPlugins`
Date: Wed, 05 Aug 2026 23:04:19 +0000
Message-ID: <518828.c5198391978@nixpkgs.nixlore.dev>
In-Reply-To: <518828@nixpkgs.nixlore.dev>
References: <518828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518828#issuecomment-5198391978
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I did figure out that we can avoid wrapping by doing

```
ps.plover.overridePythonAttrs (old: {
  dependencies = old.dependencies ++ (selectPackages ps);
  catchConflicts = false;
})
```

which gives a `plover` with the plugins just there.
