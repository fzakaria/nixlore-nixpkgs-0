From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Fri, 01 May 2026 23:11:28 +0000
Message-ID: <498932.rc3175550815@nixpkgs.nixlore.dev>
In-Reply-To: <498932.rc3094576518@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev> <498932.rc3094576518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3175550815
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -214,22 +214,24 @@ rec {
>            pkgs.brotli
>            pkgs.python3
>          ];
> -        passAsFile = [ "options" ];
>          options = builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix);

For context, the NixOS Manual "scrubs" the `pkgs` supplied to the module-eval used to evaluate options to document:

https://github.com/NixOS/nixpkgs/blob/3d32911ba5171b502b4f725927eb8e293d8c95b8/nixos/modules/misc/documentation.nix#L91-L107

I was imagining us doing something similar here.

IIRC, at this stage the options set is a _flat_ dictionary (not a recursive tree), so it'd be a simple `mapAttrs`.

The actual mapping function would house the complexity, either inheriting known attributes (applying `unsafeDiscardStringContext` as appropriate) or mapping over attrs and applying `unsafeDiscardStringContext` to any string values.

On reflection, that is fairly out of scope for this initial PR. And I'm not convinced the complexity is worth it, when the alternative is a single JSON string we can apply `unsafeDiscardStringContext` to.
