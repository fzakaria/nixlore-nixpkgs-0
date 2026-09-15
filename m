From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_12: 12.3.4 -> 12.4.2
Date: Tue, 15 Sep 2026 12:05:28 +0000
Message-ID: <563529.c5679865253@nixpkgs.nixlore.dev>
In-Reply-To: <563529@nixpkgs.nixlore.dev>
References: <563529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563529#issuecomment-5679865253
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

12.4.1 introduced a build failure:

```console
pnpm> cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release --bin=pnpm
pnpm> error: source `git+https://github.com/pnpm/node-semver-rs?rev=1ae976a0023b4dec80b1a5411ccee8343f91320e` defines source https://github.com/pnpm/node-semver-rs?rev=1ae976a0023b4dec80b1a5411ccee8343f91320e, but that source is already defined by `original-source-git-0`
pnpm> note: Sources are not allowed to be defined multiple times.
```

This reminds me of an [older cargo bug](https://github.com/NixOS/nixpkgs/issues/359340), I'll look into this problem later.
