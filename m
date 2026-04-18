From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-cpp-turboquant-amesianx: init at 1.6.0
Date: Sat, 18 Apr 2026 20:42:04 +0000
Message-ID: <510288.rc3105805155@nixpkgs.nixlore.dev>
In-Reply-To: <510288.patch.7146d46be221@nixpkgs.nixlore.dev>
References: <510288@nixpkgs.nixlore.dev> <510288.patch.7146d46be221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510288#discussion_r3105805155
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  llama-cpp,
> +  nix-update-script,
> +}:
> +
> +llama-cpp.overrideAttrs (oa: {

`overrideAttrs` are discouraged. By doing this, we put maintenance burden on `llama-cpp` maintainers to maintain this interface. The officially supported interface for override is `.override` arguments. If `override` is not enough, consider writing a separate derivation for your package instead of monkey patching it.
