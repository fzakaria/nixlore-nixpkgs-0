From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope: eval failure on aarch64-linux
Date: Fri, 21 Nov 2025 23:51:23 +0000
Message-ID: <463873.c3565020909@nixpkgs.nixlore.dev>
In-Reply-To: <463873@nixpkgs.nixlore.dev>
References: <463873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463873#issuecomment-3565020909
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> lib.meta.availableOn "aarch64-linux" aapt
false
```


What's your `nixpkgs.hostPlatform` set to?

EDIT: maybe I tested that incorrectly 🤔 

EDIT2:

```
nix-repl> lib.meta.availableOn (lib.systems.elaborate "aarch64-linux") aapt
false

nix-repl> lib.meta.availableOn (lib.systems.elaborate "x86_64-linux") aapt
true
```

the filter should be fine given it's using the elaborated system...
