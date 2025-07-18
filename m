From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: pnpm.fetchDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.
Date: Fri, 18 Jul 2025 08:50:12 +0000
Message-ID: <426301.c3088601182@nixpkgs.nixlore.dev>
In-Reply-To: <426301@nixpkgs.nixlore.dev>
References: <426301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426301#issuecomment-3088601182
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fetcherVersion` attribute for `pnpm.fetchDeps` was introduced in #422975 and is now required. The issue in your configuration arises from building _vencord_, which is included via [nixcord](https://github.com/KaylorBen/nixcord) in your `home.nix`.

The package definition for vencord in nixcord uses `pnpm.fetchDeps` but doesn't set the `fetcherVersion` (see [this line](https://github.com/KaylorBen/nixcord/blob/c70ca9da4edd70ecad0386712d12cfad07f5f529/pkgs/vencord.nix#L45)).

As a temporary workaround, you can disable nixcord in your `home.nix`, but the proper solution would be to update nixcord to include the required `fetcherVersion` attribute in the vencord package definition.
