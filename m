From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertubePlugins, peertubePlugins.akismet: init
Date: Wed, 31 Dec 2025 07:23:26 +0000
Message-ID: <474874.rc2654936549@nixpkgs.nixlore.dev>
In-Reply-To: <474874.patch.0ccedd173ced@nixpkgs.nixlore.dev>
References: <474874@nixpkgs.nixlore.dev> <474874.patch.0ccedd173ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474874#discussion_r2654936549
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube/plugins/default.nix b/pkgs/by-name/pe/peertube/plugins/default.nix

There has been an interesting pattern recently where all elements of a scope are automatically constructed from the filesystem (e.g. [yazi plugins](https://github.com/NixOS/nixpkgs/blob/90e9d593682ae89dd73409ea45e8319dff969e8e/pkgs/by-name/ya/yazi/plugins/default.nix)), which makes it easier to add/remove plugins and avoid conflicts. This can also be used to apply common changes across all plugins (update script, maintainers, metadata, ...).

For example, we can do something like:

```nix
{
  lib,
  callPackage,
  unstableGitUpdater,
}:
let
  root = ./.;
  call =
    name:
    (callPackage (root + "/${name}") { })
    // {
      passthru.updateScript = [
        ./update.sh
        (unstableGitUpdater { })
      ];
    };
in
lib.pipe root [
  builtins.readDir
  (lib.filterAttrs (_: type: type == "directory"))
  (builtins.mapAttrs (name: _: call name))
]
```
