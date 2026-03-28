From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo: drop
Date: Sat, 28 Mar 2026 17:35:34 +0000
Message-ID: <504223.rc3005089237@nixpkgs.nixlore.dev>
In-Reply-To: <504223.patch.99559b1ba4c6@nixpkgs.nixlore.dev>
References: <504223@nixpkgs.nixlore.dev> <504223.patch.99559b1ba4c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504223#discussion_r3005089237
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -976,6 +975,7 @@ mapAliases {
>    kanidmWithSecretProvisioning_1_6 = throw "'kanidmWithSecretProvisioning_1_6' has been removed as it has reached end of life"; # Added 2026-01-29
>    kapitano = throw "'kapitano' has been removed, as it is unmaintained upstream"; # Added 2025-10-29
>    karing = throw "'karing' has been removed, as it is unmaintained in nixpkgs"; # Added 2026-01-31
> +  katawa-shoujo = throw "'katawa-shoujo' has been removed, as it bundles insecure Python 2 and is unmaintained upstream. You may install 'katawa-shoujo-re-engineered' instead, which is an updated version remade by Fleeting Heartbeat Studios."; # Added 2026-03-27

> is unmaintained upstream

I mean… it's a finished closed-source binary release with unfree licensing. I'm not sure what kind of regular upstream maintenance one should expect from that. It's not a live service game or smth like that.

The game being so old that its bundled py2 predates the initial py2 EOL date of 2015 *and* the decision in 2014 to extend its life until 2020 should more than suffice as an argument.

```suggestion
  katawa-shoujo = throw "'katawa-shoujo' has been removed, as it bundles insecure Python 2. You may install 'katawa-shoujo-re-engineered' instead, which is an updated version remade by Fleeting Heartbeat Studios."; # Added 2026-03-27
```

`katawa-shoujo-re-engineered` also pulls in an insecure dependency until #504002 is merged, but at least that issue's more obvious to users…
