From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: 5.3.0 -> 6.0.2
Date: Sun, 11 Oct 2026 20:29:26 +0000
Message-ID: <571498.rc4243104993@nixpkgs.nixlore.dev>
In-Reply-To: <571498.rc4242927119@nixpkgs.nixlore.dev>
References: <571498@nixpkgs.nixlore.dev> <571498.rc4242927119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571498#discussion_r4243104993
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
> @@ -31,53 +32,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  offlineCache = fetchYarnDeps {
> -    yarnLock = "${finalAttrs.src}/yarn.lock";
> -    hash = "sha256-68aXoafE/wc1iS7HHwF7g/i8ZREoTj4bV/RL3XYc0Rs=";
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    pnpm = pnpm_12;
> +    fetcherVersion = 4;
> +    hash = "sha256-MUSxDMlbG21KSesGdEvqa2kEpuVfLlXRUX1qV/FGsSo=";

thx, https://github.com/NixOS/nixpkgs/pull/572951

Because I've also build on stable the store path with the wrong hash was present on my system...
