From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.139.0 -> 0.141.0
Date: Fri, 19 Jun 2026 05:57:46 +0000
Message-ID: <532123.c4748897669@nixpkgs.nixlore.dev>
In-Reply-To: <532123@nixpkgs.nixlore.dev>
References: <532123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532123#issuecomment-4748897669
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I was able to build this successfully on a local `aarch64-linux` VM using:

```bash
nix build .#codex --fallback -L
```

While testing, I ran into a hash mismatch for a cached `openapv` substitute:

```text
hash mismatch importing path '/nix/store/...-openapv-0.2.1.2'
```

Using `--fallback` rebuilt `openapv` from source successfully and the build completed afterwards.

I'm not sure whether this is related to the earlier `aarch64-linux` failure reported by `nixpkgs-review-gha`, but I was curious whether this kind of hash mismatch is a known substituter/cache issue or just a transient problem on my side
