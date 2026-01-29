From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add texinfoFull with Archive::Zip
Date: Thu, 29 Jan 2026 17:36:37 +0000
Message-ID: <485091.rc2742777321@nixpkgs.nixlore.dev>
In-Reply-To: <485091.patch.4a711479e0c6@nixpkgs.nixlore.dev>
References: <485091@nixpkgs.nixlore.dev> <485091.patch.4a711479e0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485091#discussion_r2742777321
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -132,14 +140,24 @@ stdenv.mkDerivation {
> [...]
> +      # Make optional perl dependencies available.
> +      # https://nixos.wiki/wiki/Perl#Wrappers_for_installed_programs.
> +      optionalString full ''
> +        for f in "$out"/bin/{pod2texi,texi2any}; do
> +          wrapProgram "$f" \
> +            --prefix PERL5LIB : "${with perlPackages; makePerlPath [ ArchiveZip ]}"
> +        done
> +      '';

`nix fmt` does not align operands at the same indentation level :(
