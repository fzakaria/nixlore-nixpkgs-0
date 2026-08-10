From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi-terraform-bridge: init at 3.135.0
Date: Mon, 10 Aug 2026 06:27:14 +0000
Message-ID: <501970.c5236658925@nixpkgs.nixlore.dev>
In-Reply-To: <501970@nixpkgs.nixlore.dev>
References: <501970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501970#issuecomment-5236658925
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nicoonoclaste, it sounds like a nice idea to me in general. I don't have anything to remark on the `pulumi-terraform-bridge` derivation itself.

I would be interested in more details on how this can then be used to generate pulumi providers from an existing terraform provider. I don't have any hands-on experience porting terraform plugins to pulumi, but reading the [Developing a New Provider](https://github.com/pulumi/pulumi-terraform-bridge/blob/main/docs/guides/new-provider.md) docs gives me the impression that it's not as straight-forward as invoking `pulumi-terraform-bridge` binary against a terraform schema.

How would you generate the `resources.go`, `pulumi-resource-*` and `pulumi-tfgen-*` files and modules dynamically during the Nix derivation? Especially the `resources.go` seems challenging, as it contains hand-written patches to map the terraform provider into an idiomatic pulumi provider (looking at [pulumi-random](https://github.com/pulumi/pulumi-random/blob/master/provider/resources.go) for example).

So yeah, if you could provide some more details about your intended approach and an example on how an existing terraform provider from Nixpkgs would be translated that would be great!
