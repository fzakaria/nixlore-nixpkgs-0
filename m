From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient: expose frontend package for build triggering
Date: Tue, 27 Oct 2026 22:23:45 +0000
Message-ID: <579682.c6455086785@nixpkgs.nixlore.dev>
In-Reply-To: <579682@nixpkgs.nixlore.dev>
References: <579682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579682#issuecomment-6455086785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That pattern is not allowed:

```
- pkgs/by-name/gr/gradient-frontend: File package.nix at line 3 contains the path expression "../gradient/frontend.nix" which may point outside the directory of that package.
  This is undesirable because it creates dependencies between internal paths, making it harder to reorganise Nixpkgs in the future.
  Alternatives include:
  - If you are creating a new version of a package with a common file between versions, consider following the recommendation in https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions.
  - If the path being referenced could be considered a stable interface with multiple uses, consider exposing it via a `pkgs` attribute, then taking it as a attribute argument in package.nix.
  - If the path being referenced is internal and has multiple uses, consider passing the file as an explicit `callPackage` argument in `pkgs/top-level/all-packages.nix`.
  - If the path being referenced is internal and will need to be modified independently of the original, consider copying it into the pkgs/by-name/gr/gradient-frontend directory.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-123)
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
```
