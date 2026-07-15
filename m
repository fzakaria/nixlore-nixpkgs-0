From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Wed, 15 Jul 2026 07:33:52 +0000
Message-ID: <536538.rc3585327636@nixpkgs.nixlore.dev>
In-Reply-To: <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3585327636
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-journal.nix b/nixos/tests/systemd-journal.nix
> @@ -14,7 +14,7 @@
>      security.audit.enable = true;
>    };
>    nodes.journaldAudit = {
> -    services.journald.audit = true;
> +    services.journald.settings.Journal.Audit = lib.mkDefault true;

Same here - if it is a test and we are sure we want it to be true, why not use regular `true` like before?
