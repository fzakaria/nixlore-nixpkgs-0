From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 06 Nov 2026 10:29:42 +0000
Message-ID: <579760.rc4491455574@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4425430272@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4425430272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4491455574
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
> @@ -102,7 +182,456 @@ let
> [...]
> +          v =
> +            let
> +              id =
> +                (supportedEval (
> +                  { config, ... }:
> +                  {
> +                    testServices.app.services.worker.identity.user = "worker-aaa";
> +                    testServices.app.services.web.identity.sameUser = config.testServices.app.services.worker;

This is technically an absolute reference because it's taking `config.testServices`, but the module system will just let you make it relative when you factor out a module to load into `app`, as in `app = { config, ... }: { services.web.identity.sameuser = config.services.worker; }`.
I have no doubt that that works, as it's a normal refactor that's pretty much guaranteed to work. (Only use of `extendModules` could make a difference, but we don't use that in modular services, so let's not get into that.)
