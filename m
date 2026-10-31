From: "Duckuk" <Duckuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sat, 31 Oct 2026 13:21:02 +0000
Message-ID: <547296.c6543900942@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-6543900942
X-GitHub-Login: Duckuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the 2.6.0 update this package spits out a non-fatal `ModuleNotFoundError: No module named 'yaml'` error upon launching Skyrim Special Edition. The game launches like normal so I'm not sure what functionality this actually affects.

I was able to get rid of the error by including the missing dependency:
```nix
amethyst-mod-manager.overridePythonAttrs (oldAttrs: {
  dependencies = oldAttrs.dependencies ++ [python3Packages.pyyaml];
})
```

Aside from this, I haven't run into other issues 🙂
