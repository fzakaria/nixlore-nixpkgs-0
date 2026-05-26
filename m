From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: non-deterministic builds
Date: Tue, 26 May 2026 10:43:29 +0000
Message-ID: <524215.c4543561787@nixpkgs.nixlore.dev>
In-Reply-To: <524215@nixpkgs.nixlore.dev>
References: <524215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524215#issuecomment-4543561787
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative `test.nix` that demonstrates the problem using `fetchgit` directly rather than via `fetchFromGitHub`:

```nix
{ pkgs ? import ./. { }, lib ? import ./lib }:
let
  gitConfig = {
    url."https://github.com/GothenburgBitFactory/".insteadOf = "https://git.tasktools.org/scm/tm/";
  };
in
pkgs.fetchgit {
  url = "https://github.com/GothenburgBitFactory/taskserver.git";
  rev = "333bee7b04adf00d0b68480342eec3a46ef0949f";
  fetchSubmodules = true;
  gitConfigFile = builtins.toFile "gitconfig" (lib.generators.toGitINI gitConfig);
  hash = "sha256-SBL1DWvUKJufd46GW3++kB7F0miw8MW/7vRr4cZsJgw=";
}
```
