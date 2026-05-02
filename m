From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sat, 02 May 2026 21:48:29 +0000
Message-ID: <482821.rc3177271864@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3177271864
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -71,7 +91,34 @@ let
> [...]
> +        ]
> +        ++ lib.optional (
> +          signatureArchive != null && !allowMissingVsceSign && vscode.hasVsceSign
> +        ) verifyVsixSignatureSetupHook
> +        ++ nativeBuildInputs;
> +
> +        # Pass signature archive path to the verification hook
> +        inherit signatureArchive;

This is done implicitly if you don't exclude it above. Exclude + inherit is mostly redundant.

One subtle difference is null vs missing. Currently, by inheriting explicitly you force the attr to always be present on the final derivation, even if it was never defined. If you use extendMkDerivation's default behavior of propagating args down to mkDerivation, then it'd only be present when actually defined.

That's important for something like `dontPatchELF ? true`, where we want to pass `dontPatchELF = true` when it's undefined. It's less important for `foo ? null`, where it'd be reasonable to _not_ pass `foo` at all when undefined.

Up to you to decide which of these is more correct.
