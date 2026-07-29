From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] worktrunk: fix build on darwin
Date: Wed, 29 Jul 2026 12:40:08 +0000
Message-ID: <546954.rc3674286746@nixpkgs.nixlore.dev>
In-Reply-To: <546954.patch.5d30563be49a@nixpkgs.nixlore.dev>
References: <546954@nixpkgs.nixlore.dev> <546954.patch.5d30563be49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546954#discussion_r3674286746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
> @@ -54,7 +54,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
> +    # These tests probe the live process table — on macOS that means libproc
> +    # (`proc_listallpids` / `proc_pidinfo`). Inside the Nix darwin sandbox,
> +    # those calls are denied. The build process can't even read its own pid
> +    # from the table, so two tests panic:
> +    "--skip=shell::utils::tests::test_process_name_and_ppid_self"
> +    "--skip=shell::utils::tests::test_probe_reports_invoked_name_for_sh"
> +  ]);

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # These tests probe the live process table — on macOS that means libproc
    # (`proc_listallpids` / `proc_pidinfo`). Inside the Nix darwin sandbox,
    # those calls are denied. The build process can't even read its own pid
    # from the table, so two tests panic:
    "--skip=shell::utils::tests::test_process_name_and_ppid_self"
    "--skip=shell::utils::tests::test_probe_reports_invoked_name_for_sh"
  ];
```
