From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Wed, 19 Aug 2026 12:38:31 +0000
Message-ID: <553241.rc3812993573@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3805590063@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3805590063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3812993573
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +    strictDeps = true;
> +    __structuredAttrs = true;
> +
> +    inherit (ocamlPackages.superbol-studio-oss) version patches;
> +    src = ocamlPackages.superbol-studio-oss.src.override {
> +      fetchSubmodules = true;
> +      hash = "sha256-/MO229R61r+Wix0rmSw/VEWmTOeq48/RvqaS3Xa1kmI=";

Possibly. The upstream ocamlPackage doesn't need the submodules, so that's why fetchSubmodule is false for it, but if we're downloading it anyway (and may need it in the future if I ever get tests working, then I guess it would be good to add everywhere. I just changed it so the parent has `fetchSubmodules`
