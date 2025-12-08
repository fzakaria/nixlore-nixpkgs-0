From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune-lsp: 18.2.0 -> 19.0.0
Date: Mon, 08 Dec 2025 14:21:10 +0000
Message-ID: <468992.c3627168557@nixpkgs.nixlore.dev>
In-Reply-To: <468992@nixpkgs.nixlore.dev>
References: <468992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468992#issuecomment-3627168557
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking changes:

1. Loading the plugin (`eval %sh{kak-lsp}`) no longer adds to your `modelinefmt` option.
   We recommend adding the following to your config, which restores the old behavior, notably adding function names (breadcrumbs) in the modeline:

   ```
   set-option global modelinefmt "%opt{lsp_modeline} %opt{modelinefmt}"
   ````

2. The goto-mode mappings (`gd`, `gr` and `gy`) are no longer added by default. We recommend you add them back with

    ```
    map global goto d <esc>:lsp-definition<ret> -docstring 'LSP definition'
    map global goto r <esc>:lsp-references<ret> -docstring 'LSP references'
    map global goto y <esc>:lsp-type-definition<ret> -docstring 'LSP type definition'
    ```
I suspect the population of Kakoune users in Nixpkgs is low enough that I don't need to write Nixpkgs release notes for this.
