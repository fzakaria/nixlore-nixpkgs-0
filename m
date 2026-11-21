From: "shunueda" <shunueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tree-sitter-grammars: deduplicate shared grammar sources
Date: Sat, 21 Nov 2026 00:16:09 +0000
Message-ID: <590959.rc4649197873@nixpkgs.nixlore.dev>
In-Reply-To: <590959.rc4648876793@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev> <590959.rc4648876793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959#discussion_r4649197873
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
> @@ -1123,11 +1102,7 @@
> [...]
> -  gotmpl = {
> -    version = "0-unstable-2026-03-21";
> -    url = "github:ngalaiko/tree-sitter-go-template";
> -    rev = "aa71f63de226c5592dfbfc1f29949522d7c95fac";
> -    hash = "sha256-QSzUyRDGdBH9TaG3YCHnJp12WcR8kdbsZFIk8I+JW1Y=";
> +  gotmpl = self.go-template // {
>      meta = {
>        license = lib.licenses.mit;

Override is actually for the maintainers. As I mentioned in the PR description -- these don't have maintainers and I don't want to automatically assign base packages' maintainers to other packages (unless if we're ok doing so). Same for your other comments.

I _can_ change to the following this if it's preferred:
```
org-nvim = self.org // {
  meta = self.org.meta // { maintainers = [ ]; };
};
```
etc.
