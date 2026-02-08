From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.25.0 -> 0.29.5
Date: Sun, 08 Feb 2026 11:11:10 +0000
Message-ID: <488220.rc2779146271@nixpkgs.nixlore.dev>
In-Reply-To: <488220.rc2779092470@nixpkgs.nixlore.dev>
References: <488220@nixpkgs.nixlore.dev> <488220.rc2779092470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488220#discussion_r2779146271
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
> @@ -31,15 +31,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
> -    # ideal method to disable auto-update
> -    sed -i '/disableautoupdate: {/,/}/ s/default: false/default: true/' "$out/bin/gemini"
> -
> -    # disable auto-update for real because the default value in settingsschema isn't cleanly applied
> -    # https://github.com/google-gemini/gemini-cli/issues/13569
> -    substituteInPlace $out/bin/gemini \
> -      --replace-fail "settings.merged.general?.disableUpdateNag" "(settings.merged.general?.disableUpdateNag ?? true)" \

There are two reasons why I didn't disable `enableAutoUpdateNotification` (previously `disableUpdateNag`):
​1. It is primarily a notification setting, allowing users to be notified of new versions without the program automatically updating. (According to the upstream implementation, this is a top-level switch for auto-update; disabling it deactivates the entire update check. It's also hidden within the settings menu.)
​2. According to [updateCheck.ts#L50-L68](https://github.com/google-gemini/gemini-cli/blob/563c83c4a320eb2eeb7e1a8b3a8e2fbd0748db4f/packages/cli/src/ui/utils/updateCheck.ts#L50-L68), auto-update for the `-bin` package is not functional since it lacks a `package.json`.
