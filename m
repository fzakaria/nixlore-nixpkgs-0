From: "kohane27" <kohane27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.9.0 -> 0.9.9
Date: Thu, 18 Sep 2025 06:03:58 +0000
Message-ID: <443682.c3305549209@nixpkgs.nixlore.dev>
In-Reply-To: <443682@nixpkgs.nixlore.dev>
References: <443682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443682#issuecomment-3305549209
X-GitHub-Login: kohane27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that it failed to build with a mismatch hash:

```
opencode-node_modules> Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/ln54svq5gar4vcc9fsxk4myls72g93rj-opencode-node_modules-0.9.9.drv':
         specified: sha256-sibjZaPzA4r/CjHg0ual5ueEELDUU1jeZjDnZEMrozI=
            got:    sha256-fGf2VldMlxbr9pb3B6zVL+fW1S8bRjefJW+jliTO73A=
error: 1 dependencies of derivation '/nix/store/ncwbzifracdw3lj7flhjprpy6cf467b6-opencode-0.9.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zg8jqggv9cqgw4nbv77c2pi5kw5nqkj2-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r9nqsmxzgfggdxjddkqbg0bl3v38yim1-home-manager-generation.drv' failed to build
┏━ 1 Errors:
┃ error: hash mismatch in fixed-output derivation '/nix/store/ln54svq5gar4vcc9fsxk4myls72g93rj-opencode-node_modules-0.9.9.drv':
┃          specified: sha256-sibjZaPzA4r/CjHg0ual5ueEELDUU1jeZjDnZEMrozI=
┃             got:    sha256-fGf2VldMlxbr9pb3B6zVL+fW1S8bRjefJW+jliTO73A=
┣━ Dependency Graph:
┃          ┌─ ↓ ✔ models-dev-0-unstable-2025-09-06
┃          │  ┌─ ↓ ✔ opencode-tui-0.9.9-go-modules
┃          ├─ ✔ opencode-tui-0.9.9 ⏱ 16s
┃          │  ┌─ ↓ ✔ source
┃          │  ├─ ↓ ✔ bun-1.2.22
┃          ├─ ⚠ opencode-node_modules-0.9.9 failed with hash mismatch after ⏱ 45s in installPhase
┃       ┌─ ⏸ opencode-0.9.9
```
