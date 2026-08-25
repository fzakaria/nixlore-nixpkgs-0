From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Tue, 25 Aug 2026 05:23:58 +0000
Message-ID: <536538.rc3849803258@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3585327636@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3585327636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3849803258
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

`Audit = mkDefault true` is intentional for the same reason as above. The journald module provides `mkOptionDefault "keep"`, and the test checks that a downstream module default can override it. Yes, `security.audit.enable = true` already enables kernel auditing, so the runtime check did not prove that the rendered value was `true`. I added an assertion against `/etc/systemd/journald.conf`.
