From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gat: 0.27.3 -> 0.30.0
Date: Sun, 31 May 2026 20:37:08 +0000
Message-ID: <526457.c4588009258@nixpkgs.nixlore.dev>
In-Reply-To: <526457@nixpkgs.nixlore.dev>
References: <526457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526457#issuecomment-4588009258
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are colliding files which cause a hash mismatch between non darwin and darwin. Both `docs/themes/rpgle.svg` and `docs/themes/RPGLE.svg` cause issues because of apples non-case-sensitive file-system. Please remove the `RPGLE.svg` in post fetch to fix this, since `rpgle.svg` seems to be the main one used. I've filed https://github.com/koki-develop/gat/pull/279 upstream.
I don't know what's the best practical fix in this case but something like this will get the job done.
```nix
src = fetchFromGitHub {
    owner = "koki-develop";
    repo = "gat";
    tag = "v${finalAttrs.version}";
    hash = "sha256-eaozzW37onfuxNI4RxVW4wRSr04DAcX+lPDesPUG5N4=";
    postFetch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
      rm $out/docs/themes/RPGLE.svg
    '';
  };
```
nixpkgs-review-gha
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526457`
Commit: [`bbeb2c7e11560557dad311231587cc27e9e5369b`](https://github.com/NixOS/nixpkgs/commit/bbeb2c7e11560557dad311231587cc27e9e5369b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbeb2c7e11560557dad311231587cc27e9e5369b..pull/526457/head))
Merge: [`8bcf9749a519132ba61517e956d5c07ed4bd3323`](https://github.com/NixOS/nixpkgs/commit/8bcf9749a519132ba61517e956d5c07ed4bd3323)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26723208584

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gat

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gat

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gat
