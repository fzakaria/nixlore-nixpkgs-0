From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.25.0 -> 0.29.5
Date: Sun, 08 Feb 2026 10:21:42 +0000
Message-ID: <488220.rc2779092470@nixpkgs.nixlore.dev>
In-Reply-To: <488220.patch.f0482afef840@nixpkgs.nixlore.dev>
References: <488220@nixpkgs.nixlore.dev> <488220.patch.f0482afef840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488220#discussion_r2779092470
X-GitHub-Login: Aleksanaa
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

Do we also have to change default value of `disableUpdateNag`?
