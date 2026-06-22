From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update treesitter org and org-nvim grammars to maintained fork
Date: Mon, 22 Jun 2026 18:29:50 +0000
Message-ID: <530059.rc3454573684@nixpkgs.nixlore.dev>
In-Reply-To: <530059@nixpkgs.nixlore.dev>
References: <530059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530059#discussion_r3454573684
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2234,6 +2234,7 @@ mapAliases {
>    transmission_4-qt = transmission_4-qt5; # Added 2026-06-05
>    travis = throw "'travis' has been removed because upstream has stopped maintaining it, and it contains dependencies with security vulnerabilities."; # Added 2026-02-14
>    treefmt2 = throw "'treefmt2' has been renamed to/replaced by 'treefmt'"; # Converted to throw 2025-10-27
> +  tree-sitter-grammars.tree-sitter-org-nvim = throw "'tree-sitter-grammars.tree-sitter-org-nvim' has been renamed to/replaced by 'tree-sitter-grammars.tree-sitter-org'"; # Converted to throw 2026-06-18

@aciceri Ah.. it looks like it didn't like what I did for the top-level aliases. Issue is I'm not exactly sure how I can implement this top-level alias without [completely rewriting the larger tree-sitter grammar declaration](https://github.com/NixOS/nixpkgs/blob/e8b7e0e6610dc36997b91bfd1a502326fe2f3383/pkgs/top-level/all-packages.nix#L5444) 😬 
```
       … while calling the 'abort' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/untrusted/pkgs/top-level/aliases.nix:214:38:
          213|     n: alias:
          214|     if builtins.hasAttr n super then abort "Alias ${n} is still in all-packages.nix" else alias;
             |                                      ^
          215|

       error: evaluation aborted with the following error message: 'Alias tree-sitter-grammars is still in all-packages.nix'
```
