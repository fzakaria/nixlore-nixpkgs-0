From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Sun, 29 Nov 2026 01:36:04 +0000
Message-ID: <576051.r6100924728@nixpkgs.nixlore.dev>
In-Reply-To: <576051@nixpkgs.nixlore.dev>
References: <576051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051#pullrequestreview-6100924728
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just sharing a few ideas/opinions at this point:

I am most convinced that this `services.oauth2-proxy-multi` construct is not the way to go about this; at least I am not aware of any other service that has this kind of "parallel" setup?

Without having a clear implementation in mind at this moment, arent [modular services](https://nixos.org/manual/nixos/stable/#modular-services) the "intended" way to solve this? Ideally the current oauth2-proxy module would then use that, but [not sure if that is acceptable yet](https://github.com/NixOS/nixpkgs/blob/master/nixos/README-modular-services.md#relation-to-nixos-modules)

Otherwise a more "traditional" solution might be to add something like an `instances` option to the current module. I personally think it would be good if the current module structure would keep working in any case
