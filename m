From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Sat, 23 May 2026 23:24:36 +0000
Message-ID: <519226.rc3293615918@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3255895182@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3255895182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3293615918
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

also isStoreBuild will mean it doesn't show the Donate link. I have ambivalent feelings on removing the donate link. nixpkgs official guidance on such things does not exist. I'm sure upstream would love me to keep it. If I'm going to remove it I'd want to do so explicitly.
