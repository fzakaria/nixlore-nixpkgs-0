From: "tempergate" <tempergate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: update dependencies
Date: Fri, 14 Aug 2026 20:52:46 +0000
Message-ID: <543477.rc3787091901@nixpkgs.nixlore.dev>
In-Reply-To: <543477.rc3610991473@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev> <543477.rc3610991473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477#discussion_r3787091901
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -16,28 +15,69 @@
> [...]
> +  withIncsrch ? true, # Incremental search plugin
> +  withInside ? true, # Inside plugin
> +  withSimpleindent ? true, # Simple indent plugin
> +  withTmppanel ? true, # Temporary panel plugin
> +  withHexitor ? true, # Hex editor plugin
> +  withOpenwith ? true, # Open with plugin
> +  withEdsort ? true, # Editor sort plugin
> +  withMemo ? true, # Memo plugin

> Should we instead pass in a list of plugins to enable/disable?

1) It was firstly my nix file that i used locally. The main reason I used true/false switches as it uses the same logic to project's cmake instructions, and it also contains back-end support switches, such as WXGTK or SDL support, but yes, we could use true/false for WX/SDL and other platform features, and a list for plugins. 
2) Current version in nixpkgs has incorrect build, and we need to accept at least the solution from that pr, than we could think about the next improvements, maybe adding mew options, like some configurable packages such as Firefox
