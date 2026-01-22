From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_fde_boot_pw: init at 0.1
Date: Thu, 22 Jan 2026 07:15:24 +0000
Message-ID: <481342.rc2715619907@nixpkgs.nixlore.dev>
In-Reply-To: <481342.patch.7317f53279c6@nixpkgs.nixlore.dev>
References: <481342@nixpkgs.nixlore.dev> <481342.patch.7317f53279c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481342#discussion_r2715619907
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_fde_boot_pw/package.nix b/pkgs/by-name/pa/pam_fde_boot_pw/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pkg-config,
> +  pam,
> +  keyutils,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "pam_fde_boot_pw";
> +  version = "0.1";

```suggestion
  version = "0-unstable-2025-02-14";
```
Please review the [package versioning guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning):
- The version attribute _must_ start with a digit.
- If we're tracking a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the fetched commit. The date must be in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) "YYYY-MM-DD" format.
  - If a project has no suitable preceding releases, then the latest upstream version in the above schema should be `0`.
