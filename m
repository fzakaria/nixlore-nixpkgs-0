From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerouting: 2.1.0 -> 2.2.1
Date: Thu, 30 Apr 2026 06:14:25 +0000
Message-ID: <514956.rc3165970934@nixpkgs.nixlore.dev>
In-Reply-To: <514956.patch.a082ced3f150@nixpkgs.nixlore.dev>
References: <514956@nixpkgs.nixlore.dev> <514956.patch.a082ced3f150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514956#discussion_r3165970934
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
> @@ -4,27 +4,48 @@
> [...]
>    copyDesktopItems,
> -  jre,
> +  jre25_minimal,
>  }:
> +
> +let
> +  jre = jre25_minimal.override {
> +    modules =[

`modules =[` is inconsistent with the surrounding Nix formatting (and other `jre*_minimal.override` usages in-tree). Please format this as `modules = [` for readability and to match nixfmt/nixpkgs conventions.
