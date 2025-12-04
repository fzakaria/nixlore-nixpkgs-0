From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bash: migrate to by-name
Date: Thu, 04 Dec 2025 00:21:01 +0000
Message-ID: <467654.rc2587003171@nixpkgs.nixlore.dev>
In-Reply-To: <467654.patch.e28cca8ebfcd@nixpkgs.nixlore.dev>
References: <467654@nixpkgs.nixlore.dev> <467654.patch.e28cca8ebfcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467654#discussion_r2587003171
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashInteractive/package.nix b/pkgs/by-name/ba/bashInteractive/package.nix
> @@ -0,0 +1,6 @@
> +{ bash }:
> +let
> +  # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
> +  bashInteractive = bash;
> +in
> +bashInteractive

[nitpick] This package creates an unnecessary intermediate variable. The code can be simplified to just `bash` without the `let...in` block, since it's just creating an alias. However, note that the warning comment should be preserved if simplified.
```suggestion
# WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
bash
```
