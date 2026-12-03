From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lolcode: 0.11.2 -> 1.3
Date: Thu, 03 Dec 2026 09:40:26 +0000
Message-ID: <596217.r6167159822@nixpkgs.nixlore.dev>
In-Reply-To: <596217@nixpkgs.nixlore.dev>
References: <596217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596217#pullrequestreview-6167159822
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I re-tested and the check works this time.

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-596217-2]$ nix-build ./nixpkgs -A lolcode.src --check
checking outputs of '/nix/store/h1is82s3w8r4fw5wnf3v9wh8b8y06y6a-source.drv'...
...
/nix/store/ykx7ijsm6im0kviv3wl2k399jvxa88d0-source


[nix-shell:~/.cache/nixpkgs-review/pr-596217-2]$ results/lolcode-aarch64-darwin/bin/lolcode-lci -v
results/lolcode-aarch64-darwin/bin/lolcode-lci v0.10.5


[nix-shell:~/.cache/nixpkgs-review/pr-596217-2]$ printf 'HAI 1.2\nVISIBLE "HAI WORLD"\nKTHXBYE\n' > /tmp/hai.lol

[nix-shell:~/.cache/nixpkgs-review/pr-596217-2]$ results/lolcode-aarch64-darwin/bin/lolcode-lci /tmp/hai.lol
HAI WORLD
```

I saw that the version `v0.10.5` comes from upstream, `main.c` hardcodes `char *revision = "v0.10.5";` at the `v1.3` tag.
https://github.com/justinmeza/lci/blob/v1.3/main.c#L154

We have two possible solutions here:

1. We leave the version as is
2. We patch it using something like the following:

```nix
postPatch = ''
  substituteInPlace main.c --replace-fail '"v0.10.5"' '"v${finalAttrs.version}"'
'';
```

I don't have a strong opinion, I'll leave the decision to you.

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
