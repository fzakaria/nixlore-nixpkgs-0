From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] losslesscut: 3.69.0 -> 3.70.1; fix update script; use dynamic patching
Date: Thu, 29 Oct 2026 13:54:06 +0000
Message-ID: <578801.rc4413192456@nixpkgs.nixlore.dev>
In-Reply-To: <578801.rc4372478393@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev> <578801.rc4372478393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801#discussion_r4413192456
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -19,35 +19,16 @@ let
> [...]
> -    '';
> +    hash = "sha256-GT1oXlgg0uUdf171NRSXM5uZjetj7bRr3LgZQ8eLXK4=";
>    };
> 
>    patches = [
> -    # fixes a few things that try to guess whether it's a dev build
> -    ./undev.patch
> -    ./disable-update-check.patch

I re-implemented the update script disabling logic.
Here are the difference between the patch and the substitution:

disable-update-check.patch removes the configuration option enableUpdateChecker, which inherently means patching every lines of code touching it.

The substitution method keeps the configuration option but replaces
* Its default value: from `true` to `false`
* The configuration getter: always return false for key `'enableUpdateChecker'`.
* The UI: See below.

disable-update-check.patch removes the switch from the "Files > Settings" UI.
The substitution method keep the switch but make it unchecked and non-interactive (grayed out).
