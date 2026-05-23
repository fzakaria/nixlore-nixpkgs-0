From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Sat, 23 May 2026 23:22:11 +0000
Message-ID: <519226.rc3293614013@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3255895182@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3255895182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3293614013
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/disable-update-check.patch b/pkgs/by-name/lo/losslesscut/disable-update-check.patch
> @@ -0,0 +1,102 @@
> [...]
> +@@ -371,14 +370,6 @@ async function init() {
> +     createWindow();
> +     // will also updateMenu and set about panel options
> +     await changeLanguage(language);
> +-
> +-    const enableUpdateCheck = configStore.get('enableUpdateCheck');
> +-
> +-    if (!disableNetworking && enableUpdateCheck && !isStoreBuild) {

Setting `isStoreBuild = true` will 

- cause the help menu to say its an "App Store edition"
- not show the version in some places
- not show the "You might want to redact any sensitive information like paths." warning
- not show the auto-update setting at all, rather than the current code which will make it clear that it being disabled is nixpkgs' fault to anyone that looks for that setting

These are all changes I *don't* want to make. Also, it's not clear what kind of bugs this might introduce in future updates. I *like* that the patches will fail to apply when the code changes, that's an indication that they need to be reviewed to make sure they will still have the intended effect.
