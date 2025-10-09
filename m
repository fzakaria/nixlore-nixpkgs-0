From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghidra-server: init
Date: Thu, 09 Oct 2025 17:47:28 +0000
Message-ID: <438984.rc2417506493@nixpkgs.nixlore.dev>
In-Reply-To: <438984.rc2417370589@nixpkgs.nixlore.dev>
References: <438984@nixpkgs.nixlore.dev> <438984.rc2417370589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438984#discussion_r2417506493
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/ghidra-server.nix b/nixos/modules/services/databases/ghidra-server.nix
> @@ -0,0 +1,239 @@
> [...]
> +    else if cfg.authentication.type == "jaas" then
> +      "-a4"
> +    else
> +      null;
> +
> +  mapToIndexedAttrs = xs: lib.attrsToList (lib.imap0 (i: lib.nameValuePair (toString i)) xs);
> +
> +  ghidraServerConfig = (lib.filterAttrsRecursive (_: v: v != null) {

Thank you. Yeah, there were a few things missing. I didn't have the time to test it yet, so I didn't notice.
