From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 06 Nov 2026 16:13:24 +0000
Message-ID: <579760.rc4494701143@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4492409086@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4492409086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4494701143
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
> @@ -102,7 +182,456 @@ let
> [...]
> +        {
> +          name = "scenario-derived-user-too-long-errors";
> +          v =
> +            (builtins.tryEval
> +              (supportedEval { testServices."aaaaaaaaaaaaaaaaaaaaaaaaaaaa" = { }; })
> +              .config.testServices."aaaaaaaaaaaaaaaaaaaaaaaaaaaa".identity.user
> +            ).success == false;
> +        }

Resolved in Modular Services Meeting `#11`.
