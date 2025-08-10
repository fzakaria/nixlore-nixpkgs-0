From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sun, 10 Aug 2025 07:36:56 +0000
Message-ID: <432035.rc2265157506@nixpkgs.nixlore.dev>
In-Reply-To: <432035.patch.4cd81eaad5bd@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.patch.4cd81eaad5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2265157506
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-cli/package.nix b/pkgs/by-name/cu/cursor-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  fetchurl,
> +  stdenv,
> +  autoPatchelfHook,
> +}:
> +
> +let
> +  inherit (stdenv) hostPlatform;
> +  version = "2025.08.08-f57cb59";

```suggestion
  version = "0-unstable-2025-08-08";
```
Please review the [package versioning guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning):
- The version attribute _must_ start with a digit.
- If we're tracking a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the fetched commit. The date must be in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) "YYYY-MM-DD" format.
  - If a project has no suitable preceding releases, then the latest upstream version in the above schema should be `0`.
