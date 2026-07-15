From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Wed, 15 Jul 2026 07:40:55 +0000
Message-ID: <536538.rc3585368103@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3585327636@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3585327636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3585368103
X-GitHub-Login: JamieMagee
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

`mkDefault true` verifies that another module can override the `Audit = keep` option default. A plain `true` would pass even if the priorities were wrong.
