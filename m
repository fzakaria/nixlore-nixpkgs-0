From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Tue, 14 Jul 2026 02:35:05 +0000
Message-ID: <536538.rc3575652069@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3510145061@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3510145061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3575652069
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -59,6 +57,12 @@
> [...]
>  - `services.timesyncd.extraConfig` has been removed in favor of the structured [](#opt-services.timesyncd.settings.Time) option. Use `services.timesyncd.settings.Time` to set any `timesyncd.conf(5)` option directly. For example, replace `services.timesyncd.extraConfig = "PollIntervalMaxSec=180";` with `services.timesyncd.settings.Time.PollIntervalMaxSec = 180;`.
>  
> +- `services.journald` has been migrated to the structured [](#opt-services.journald.settings.Journal) option, which accepts any `journald.conf(5)` option directly. As part of this:
> +  - `services.journald.extraConfig` has been removed. Set the equivalent options under `services.journald.settings.Journal` instead. For example, replace `services.journald.extraConfig = "Storage=volatile";` with `services.journald.settings.Journal.Storage = "volatile";`.
> +  - `services.journald.storage`, `services.journald.rateLimitInterval`, `services.journald.rateLimitBurst` and `services.journald.forwardToSyslog` have been renamed to `services.journald.settings.Journal.Storage`, `services.journald.settings.Journal.RateLimitIntervalSec`, `services.journald.settings.Journal.RateLimitBurst` and `services.journald.settings.Journal.ForwardToSyslog` respectively.
> +  - `services.journald.console` has been removed. Set `services.journald.settings.Journal.ForwardToConsole = true;` together with `services.journald.settings.Journal.TTYPath` instead.
> +  - `services.journald.audit` has been removed. Set `services.journald.settings.Journal.Audit` instead. The previous `"keep"` default corresponds to leaving the setting unset, so the generated configuration no longer emits a literal `Audit=keep` line by default.
> +

Why should that bullet point remain? It's no different than the others were; anyone who would need to know about that change will be made to know it by the module system messages. It's just making the release notes larger for nobody's benefit.
