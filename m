From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 27 Nov 2026 18:58:04 +0000
Message-ID: <579760.rc4722837309@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.10b1a9246f2a@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.10b1a9246f2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4722837309
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/types.nix b/lib/services/types.nix
> @@ -0,0 +1,27 @@
> [...]
> +    This is the same idiom as nixops4's resource reference type, which checks
> +    for its `absoluteMemberPath` option.
> +  */
> +  modularServiceReference = mkOptionType {
> +    name = "modular-service-reference";
> +    description = "modular service reference";
> +    descriptionClass = "noun";
> +    check = value: value ? absoluteServicePath;

this kinda 'locks' the service reference to systemd, could we instead have a kind of `_type = "service"` and check for that instead? 🤔
