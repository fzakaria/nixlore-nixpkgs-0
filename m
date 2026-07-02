From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Thu, 02 Jul 2026 02:49:52 +0000
Message-ID: <536538.rc3510145061@nixpkgs.nixlore.dev>
In-Reply-To: <536538.r4614154242@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.r4614154242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3510145061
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

Release notes that just reiterate what's already made clear by the warnings / assertions from the module system are a waste of space and just make the release notes harder for end users to read through for no reason. I would simply not touch the release notes at all for this change. Everything about it is conveyed to the user via the module system messages.
