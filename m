From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satochip-utils: init at 0.4.1
Date: Thu, 19 Nov 2026 17:40:46 +0000
Message-ID: <559720.rc4632702143@nixpkgs.nixlore.dev>
In-Reply-To: <559720.patch.701b5c0d1079@nixpkgs.nixlore.dev>
References: <559720@nixpkgs.nixlore.dev> <559720.patch.701b5c0d1079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559720#discussion_r4632702143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysatochip/default.nix b/pkgs/development/python-modules/pysatochip/default.nix
> @@ -2,33 +2,68 @@
> [...]
> -  propagatedBuildInputs = [
> +  postPatch = ''
> +        # Make the optional 'nostr' dependency lazy in the CLI module.
> +        # We do not package 'nostr' (python-nostr) because it is unmaintained upstream,
> +        # relies on outdated 'secp256k1' bindings incompatible with modern libsecp256k1,
> +        # and is only needed for the single 'nostr_publish_message' command.
> +        substituteInPlace satochip_cli.py \
> +          --replace-fail "from nostr.event import Event, EventKind" "try:

```suggestion
    # Make the optional 'nostr' dependency lazy in the CLI module.
    # We do not package 'nostr' (python-nostr) because it is unmaintained upstream,
    # relies on outdated 'secp256k1' bindings incompatible with modern libsecp256k1,
    # and is only needed for the single 'nostr_publish_message' command.
    substituteInPlace satochip_cli.py \
      --replace-fail "from nostr.event import Event, EventKind" "try:
```
