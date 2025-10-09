From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghidra-server: init
Date: Thu, 09 Oct 2025 16:47:26 +0000
Message-ID: <438984.rc2417370589@nixpkgs.nixlore.dev>
In-Reply-To: <438984.patch.af252305760a@nixpkgs.nixlore.dev>
References: <438984@nixpkgs.nixlore.dev> <438984.patch.af252305760a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438984#discussion_r2417370589
X-GitHub-Login: h7x4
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

Seems like the patch I suggested earlier was a bit broken. This should at least fix the current error.

```suggestion
  ghidraServerConfig = lib.filterAttrsRecursive (_: v: v != null) {
```

Consider formatting the file as well
