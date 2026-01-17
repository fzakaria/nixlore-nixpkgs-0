From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 17 Jan 2026 21:24:36 +0000
Message-ID: <479368.c3764358875@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3764358875
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update script is still broken by the way:
```console
error: attribute 'src' missing
       at «string»:1:147:
            1| let pkgs = (let tree = import ./.; in if builtins.isFunction tree then tree {} else tree); in pkgs.hytale-launcher.src.drvAttrs.outputHashAlgo or pkgs.hytale-launcher.src.drvAttrs.outputHash
```

Probably we just need to update `hytale-launcher.unwrapped` instead of `hytale-launcher` with the current code, but unless something is wrong with https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2687685015, we should use that for simplicity.

There are a few other unresolved comments about the update script and trying to not vendor java, but overall I think this package is good enough, except of course the auto update breaking hashes.

Since you mentioned in the description that updates are not working (maybe mention the source should be overridden), should we merge this soon and expect users to regularly override the source? Looks like updates are daily for now, and even if we update it really quickly, it still takes a few days before it reaches unstable channels.
