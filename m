From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: allow spaces in pathsToLink
Date: Wed, 15 Oct 2025 02:07:07 +0000
Message-ID: <451871.c3404251223@nixpkgs.nixlore.dev>
In-Reply-To: <451871@nixpkgs.nixlore.dev>
References: <451871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451871#issuecomment-3404251223
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I performed the following tests to confirm that the layout of existing `buildEnv`-constructed packages stay the same.
```bash
diff -u \
    <(
        nix build --no-link --print-out-paths -f "$(nix eval --raw .?rev=$(git rev-parse HEAD~1)#path)" lua.buildEnv \
        | xargs -I{} nix run .?ref=origin/nixos-unstable-small#tree -- -a {}
    ) \
    <(
        nix build --no-link --print-out-paths -L -f . lua.buildEnv \
        | xargs -I{} nix run .?ref=origin/nixos-unstable-small#tree -- -a {}
    )
```
```bash
diff -u \
    <(
        nix build --no-link --print-out-paths -f "$(nix eval --raw .?rev=$(git rev-parse HEAD~1)#path)" python3.buildEnv \
        | xargs -I{} nix run .?ref=origin/nixos-unstable-small#tree -- -a {}
    ) \
    <(
        nix build --no-link --print-out-paths -L -f . python3.buildEnv \
        | xargs -I{} nix run .?ref=origin/nixos-unstable-small#tree -- -a {}
    )
```
