From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Sat, 14 Nov 2026 03:40:51 +0000
Message-ID: <579213.rc4571278573@nixpkgs.nixlore.dev>
In-Reply-To: <579213.rc4564685510@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev> <579213.rc4564685510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#discussion_r4571278573
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -104,326 +107,381 @@ let
> [...]
> -  };
> +  base = stdenv.mkDerivation (finalAttrs: {
> +    pname =
> +      "virtualbox"
> +      + optionalString enableKvm "-kvm"
> +      + optionalString headless "-headless"
> +      + optionalString enableHardening "-hardened";
> +    version = "${finalAttrs.virtualboxVersion}${finalAttrs.virtualboxSubVersion}";

Moved the suffix change to a separate commit.
