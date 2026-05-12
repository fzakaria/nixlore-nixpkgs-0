From: "Likivik" <Likivik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthly: move to earthbuild 0.8.17
Date: Tue, 12 May 2026 15:04:10 +0000
Message-ID: <463269.rc3227516143@nixpkgs.nixlore.dev>
In-Reply-To: <463269.rc3224790329@nixpkgs.nixlore.dev>
References: <463269@nixpkgs.nixlore.dev> <463269.rc3224790329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463269#discussion_r3227516143
X-GitHub-Login: Likivik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earthbuild/package.nix b/pkgs/by-name/ea/earthbuild/package.nix
> @@ -4,24 +4,26 @@
> [...]
> +    hash = "sha256-ATdNA9KjAXsxMiez3AF6TxK7OujNDABY8jB6hXeSNpc=";
>    };
>  
> -  vendorHash = "sha256-kEgg7zrT69X4yrsGtLyvnrGQ7+sXaEzdqd4Fz7rpFyg=";
> +  vendorHash = "sha256-49FWzLHEbgwWOXT1uPshdY5risFHInA541Mfhu7v08A=";
> +
> +  # when true, just one subPackage is built even though two are listed
> +  __structuredAttrs = false;

I looked into it, didn't find concrete suggestions of what to do about it unfortunately, don't understand it myself

Related issue: https://github.com/NixOS/nixpkgs/issues/205690

Check creation: https://github.com/NixOS/nixpkgs-vet/pull/203

Docs mentions: 
https://nix.dev/manual/nix/2.31/store/derivation/#structured-attrs
https://nix.dev/manual/nix/2.31/language/advanced-attributes.html#adv-attr-structuredAttrs

**Probably the most helpful:**
Simillar question from another package: https://github.com/NixOS/nixpkgs/pull/494879#issuecomment-4242121949
Found there: https://nixos.mayflower.consulting/blog/2020/01/20/structured-attrs/

IDK but related: https://github.com/NixOS/nix/issues/14847
