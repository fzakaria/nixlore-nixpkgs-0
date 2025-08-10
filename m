From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 21:28:48 +0000
Message-ID: <432529.rc2265451648@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.248fc718aee5@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.248fc718aee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265451648
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/contracts/fileBackup/restic.nix b/nixos/tests/contracts/fileBackup/restic.nix
> @@ -0,0 +1,32 @@
> [...]
> +{
> +  name = "contracts-fileBackup-restic";
> +  meta.maintainers = [ lib.maintainers.ibizaman ];
> +  # I tried using the following line but it leads to infinite recursion.
> +  # Instead, I made a hacky import. pkgs.callPackage was also giving an
> +  # infinite recursion.
> +  #
> +  #     } // config.contracts.fileBackup.behaviorTest {

Correct, the module attrset must not be strict in (require evaluation of) `config` or even `options`.
Maybe `imports` could be useful here? Not sure I see "a hacky import".
