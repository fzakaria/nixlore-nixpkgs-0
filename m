From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] obs-studio: 31.1.2 -> 32.0.1
Date: Sat, 04 Oct 2025 20:28:10 +0000
Message-ID: <447035.c3368521174@nixpkgs.nixlore.dev>
In-Reply-To: <447035@nixpkgs.nixlore.dev>
References: <447035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447035#issuecomment-3368521174
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exposed minor eval failure in `master`:

```
$ nix build --no-link -f. ndi.tests
error:
       … while evaluating the attribute 'obs-ndi'
         at pkgs/by-name/nd/ndi/package.nix:68:34:
           67|   passthru.tests = {
           68|     inherit (obs-studio-plugins) obs-ndi;
             |                                  ^
           69|   };

       error: attribute 'obs-ndi' missing
       at pkgs/by-name/nd/ndi/package.nix:68:34:
           67|   passthru.tests = {
           68|     inherit (obs-studio-plugins) obs-ndi;
             |                                  ^
           69|   };
```

Worth removing reference as well?
