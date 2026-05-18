From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Mon, 18 May 2026 01:30:23 +0000
Message-ID: <519226.rc3255895182@nixpkgs.nixlore.dev>
In-Reply-To: <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3255895182
X-GitHub-Login: uninsane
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

did you try forcing `isStoreBuild = true`? that looks to disable the auto-updater //and// the calls into `loadMifiLink()` which you're otherwise patching out via `stub-load-mifi.patch`.
