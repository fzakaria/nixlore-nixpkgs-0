From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Wed, 11 Sep 2024 17:05:37 +0000
Message-ID: <341215.rc1755183159@nixpkgs.nixlore.dev>
In-Reply-To: <341215.patch.e980e181b166@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.patch.e980e181b166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1755183159
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13199,6 +13199,17 @@ self: super: with self; {
> [...]
> +
> +  qubes-core-admin-client = callPackage ../development/python-modules/qubes-core-admin-client { };
> +
> +  qubes-core-qrexec = callPackage ../development/python-modules/qubes-core-qrexec { };
> +
> +  qubes-core-qubesdb = toPythonModule (pkgs.qubes-core-qubesdb.override {
> +    inherit python;
> +    withPython = true;

Might be better to make the main derivation have `withPython ? true,` and drop the override.
