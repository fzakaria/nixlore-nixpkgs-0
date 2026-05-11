From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 4.1.0 -> 4.3.0
Date: Mon, 11 May 2026 19:43:57 +0000
Message-ID: <519131.rc3221673083@nixpkgs.nixlore.dev>
In-Reply-To: <519131.patch.e6e29d3c22d5@nixpkgs.nixlore.dev>
References: <519131@nixpkgs.nixlore.dev> <519131.patch.e6e29d3c22d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519131#discussion_r3221673083
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
> @@ -42,10 +42,6 @@ rustPlatform.buildRustPackage {
>      # Hardcode a shell
>      substituteInPlace daemon/src/repositories/utils.rs \
>        --replace-fail 'Command::new("sh")' 'Command::new("${runtimeShell}")'
> -
> -    # This is supposed to be a "nix-compatible file path", but there is nothing that actually does the substitution

Should be covered here now:
https://gitlab.com/coolercontrol/coolercontrol/-/blob/main/coolercontrold/daemon/src/repositories/hwmon/pci_ids.rs?ref_type=heads#L45
