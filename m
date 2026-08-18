From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 15:36:43 +0000
Message-ID: <553241.rc3805590063@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.15e2a36584dd@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.15e2a36584dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3805590063
X-GitHub-Login: lucasew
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

I feel this is going to bring trouble on update scripts, like, it updates but this hash becomes stale.

Shouldn't this be moved to the package being overriden?
