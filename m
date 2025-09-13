From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: extract $phases definition and add printPhases function
Date: Sat, 13 Sep 2025 15:01:39 +0000
Message-ID: <441897.rc2346781972@nixpkgs.nixlore.dev>
In-Reply-To: <441897.rc2345059940@nixpkgs.nixlore.dev>
References: <441897@nixpkgs.nixlore.dev> <441897.rc2345059940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441897#discussion_r2346781972
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1760,6 +1760,24 @@ runPhase() {
> [...]
> +
> +printPhases() {
> +    definePhases
> +    # one phase per line, to make it easy to consume with tools like xargs
> +    # explicitly uses the same splitting as genericBuild
> +    for p in ${phases[*]}; do
> +        printf '%s\n' "$p"
> +    done

:-( Yes.

```bash
❯ bash -c 'func() { for p in "still visible"; do :; done; }; func; echo $p'
still visible
❯ bash -c 'func() { local p; for p in "still visible"; do :; done; }; func; echo $p'
```

My bash foo is obviously not very good. Thanks for noticing!
