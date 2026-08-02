From: "mpipalia" <mpipalia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: netbird-ui
Date: Sun, 02 Aug 2026 19:27:01 +0000
Message-ID: <547976.c5159967503@nixpkgs.nixlore.dev>
In-Reply-To: <547976@nixpkgs.nixlore.dev>
References: <547976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547976#issuecomment-5159967503
X-GitHub-Login: mpipalia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having the same problem. You are correct with the `Exec=...` line. What's going on is the Netbird module is creating a wrapper which has the substitute line that fails: https://github.com/NixOS/nixpkgs/blob/b79f6d98b3cf9d0b993e48972568df587e3477d9/nixos/modules/services/networking/netbird.nix#L344
The latest version of the module has the fix. Since your OS is 26.05, it is still using the stable version of the module. You need to switch to the unstable version (I'm using flakes, so this might be a bit different for non-flake users):

```nix
disabledModules = [ "services/networking/netbird.nix" ];
imports = [
  "${inputs.nixpkgs-unstable}/nixos/modules/services/networking/netbird.nix"
];
```
More details: https://nixos.org/manual/nixos/stable/index.html#sec-replace-modules
