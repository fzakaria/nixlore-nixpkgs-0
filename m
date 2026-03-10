From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grocy: 4.5.0 -> 4.6.0
Date: Tue, 10 Mar 2026 00:14:34 +0000
Message-ID: <497612.rc2908599335@nixpkgs.nixlore.dev>
In-Reply-To: <497612.patch.7f5ae56a4bc9@nixpkgs.nixlore.dev>
References: <497612@nixpkgs.nixlore.dev> <497612.patch.7f5ae56a4bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497612#discussion_r2908599335
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -129,6 +177,8 @@ in
>        Setting('CURRENCY', '${cfg.settings.currency}');
>        Setting('CALENDAR_FIRST_DAY_OF_WEEK', '${toString cfg.settings.calendar.firstDayOfWeek}');
>        Setting('CALENDAR_SHOW_WEEK_OF_YEAR', ${boolToString cfg.settings.calendar.showWeekNumber});
> +      Setting('ENTRY_PAGE', '${cfg.settings.entryPage}');
> +      ${cfg.settings.extraConfig}

```suggestion
      ${cfg.extraConfig}
```

Otherwise it fails to evaluate
