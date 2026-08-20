From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 11:26:56 +0000
Message-ID: <547171.rc3821094641@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.673289b13088@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.673289b13088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3821094641
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets.nix b/nixos/modules/security/secrets.nix
> @@ -0,0 +1,349 @@
> [...]
> +  # place. In the future, it might be worth creating a modified version of
> +  # `attrsOf` that does not have this issue, although the added complexity is
> +  # not worth it right now.
> +  safeName =
> +    of:
> +    addCheck str (
> +      s:
> +      if lib.strings.match "[a-zA-Z0-9:_\\.-]*" s == null then

this `safeName` allows generators and filenames to have names like
- `..` 
- `""`
- `-rf`
- `.`

which can lead to shell escape bugs, and data corruption. The example backends are  vulnerable to this
