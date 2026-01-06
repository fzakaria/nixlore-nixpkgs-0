From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimserver: fix perl 5.42 runtime compatibility
Date: Tue, 06 Jan 2026 08:47:51 +0000
Message-ID: <477286.rc2664143175@nixpkgs.nixlore.dev>
In-Reply-To: <477286.patch.f0e8699e668d@nixpkgs.nixlore.dev>
References: <477286@nixpkgs.nixlore.dev> <477286.patch.f0e8699e668d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477286#discussion_r2664143175
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
> @@ -99,12 +99,13 @@ perlPackages.buildPerlPackage rec {
> [...]
> +      MROCompat
>        NetHTTP
>        NetHTTPSNB
>        PathClass
>        ProcBackground
>        # SQLAbstract # DBI Exception: DBD::SQLite::db prepare_cached failed: no such function: ARRAY
> -      SQLAbstractLimit
> +      # SQLAbstractLimit

Commented-out code tends to confuse readers.

Two options:
- It’s no longer needed → let’s remove it.
- It’s still useful → in that case, let’s add a comment explaining why, like the other ones.
