From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: merge-syncthing-config breaks with unix socket
Date: Sat, 11 Jul 2026 11:49:17 +0000
Message-ID: <540717.c4945414066@nixpkgs.nixlore.dev>
In-Reply-To: <540717@nixpkgs.nixlore.dev>
References: <540717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540717#issuecomment-4945414066
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AI generated workaround for the time being:

```nix
{
  modulesPath,
  ...
}:
let
  origSyncthingModule = builtins.readFile "${modulesPath}/services/networking/syncthing.nix";
  patchedText =
    builtins.replaceStrings
      [ "http://.\${path}" ]
      [ "http://syncthing.local\${path}" ]
      origSyncthingModule;
  patchedSyncthingModule =
    # replaceStrings silently no-ops if the pattern isn't found, so fail
    # loudly if upstream ever changes/fixes that line
    assert patchedText != origSyncthingModule;
    builtins.toFile "syncthing-patched.nix" patchedText;
in
{
  disabledModules = [ "services/networking/syncthing.nix" ];
  imports = [ patchedSyncthingModule ];
}
```
