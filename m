From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Mon, 25 May 2026 08:22:24 +0000
Message-ID: <512046.rc3296941124@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.52725b44b695@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.52725b44b695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3296941124
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "frontend"
> +      ];
> +    };
> +
> +    inherit meta;

This is not the correct place for `meta`. Please move it from `passthru` to its usual place. Else, it will not be correct:

```nix
# in passthru
nix-repl> funkwhale.meta
{
  changelog = "https://docs.funkwhale.audio/changelog.html";
  description = "Federated platform for audio streaming, exploration, and publishing";
  downloadPage = "https://dev.funkwhale.audio/funkwhale/funkwhale";
  homepage = "https://www.funkwhale.audio/";
  license = { ... };
  mainProgram = "funkwhale-manage";
  teams = [ ... ];
}
```

vs

```nix
nix-repl> funkwhale.meta
{
  available = true;
  broken = false;
  changelog = "https://docs.funkwhale.audio/changelog.html";
  description = "Federated platform for audio streaming, exploration, and publishing";
  downloadPage = "https://dev.funkwhale.audio/funkwhale/funkwhale";
  homepage = "https://www.funkwhale.audio/";
  identifiers = { ... };
  insecure = false;
  isBuildPythonPackage = [ ... ];
  license = { ... };
  mainProgram = "funkwhale-manage";
  maintainers = [ ... ];
  name = "funkwhale-2.0.2";
  nonTeamMaintainers = [ ... ];
  outputsToInstall = [ ... ];
  platforms = [ ... ];
  position = "...";
  teams = [ ... ];
  teamsPosition = { ... };
  unfree = false;
  unsupported = false;
}
```
