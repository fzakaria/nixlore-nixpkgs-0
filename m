From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 14 Aug 2026 16:13:55 +0000
Message-ID: <547171.rc3785432657@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3785432657
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-secrets/basic-generators/config/config2.nix b/nixos/tests/nixos-secrets/basic-generators/config/config2.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "${modulesPath}/security/vars.nix"
> +  ];
> +
> +  vars = {
> +    prompts.example.description = "Your name";
> +
> +    generators.example = {
> +      prompts = [ "example" ];

Why this indirection? I would make prompts an attribute set.

imagine you want to create vars programmatically, instead of you just creating the attribute set with map like we do everywhere, we have to create globally uniq attribute set keys in vars.prompts, and than reference them here. Just because you might want to recycle a prompt once every 100 years.
