From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.chrischinchilla.vscode-pandoc: build from source
Date: Tue, 04 Aug 2026 13:41:25 +0000
Message-ID: <549024.rc3713063402@nixpkgs.nixlore.dev>
In-Reply-To: <549024.patch.5fe82392be89@nixpkgs.nixlore.dev>
References: <549024@nixpkgs.nixlore.dev> <549024.patch.5fe82392be89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549024#discussion_r3713063402
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/chrischinchilla.vscode-pandoc/default.nix b/pkgs/applications/editors/vscode/extensions/chrischinchilla.vscode-pandoc/default.nix
> @@ -1,30 +1,71 @@
> [...]
> +  inherit (finalAttrs.src) version;
> +  vscodeExtPublisher = "chrischinchilla";
> +  vscodeExtName = "vscode-pandoc";
> +  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
> +  src = vsix;
> +  buildInputs = [ pandoc ]; # The Nix path scanner can't see into the VSIX.
> +  passthru = {
> +    vsix = finalAttrs.src;

What does adding this to passthru accomplish that fetching the derivation's `.src` attribute doesn't?
