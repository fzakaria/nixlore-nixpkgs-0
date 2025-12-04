From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix nix-env eval in cross
Date: Thu, 04 Dec 2025 23:45:21 +0000
Message-ID: <467887.c3614757077@nixpkgs.nixlore.dev>
In-Reply-To: <467887@nixpkgs.nixlore.dev>
References: <467887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467887#issuecomment-3614757077
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now enough to do:

```
nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f . -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --argstr crossSystem x86_64-cygwin --arg config '{ allowBroken = true; allowUnfree = true; checkMeta = true; }'
```

for both x86_64-cygwin and aarch64-linux.
