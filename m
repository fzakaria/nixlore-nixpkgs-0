From: "autopeasant" <autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhk-agent: fix startup EACCES on smart-macro docs copy
Date: Mon, 03 Aug 2026 22:01:28 +0000
Message-ID: <548597.rc3707980355@nixpkgs.nixlore.dev>
In-Reply-To: <548597.rc3707510046@nixpkgs.nixlore.dev>
References: <548597@nixpkgs.nixlore.dev> <548597.rc3707510046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548597#discussion_r3707980355
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhk-agent/package.nix b/pkgs/by-name/uh/uhk-agent/package.nix
> @@ -69,6 +69,30 @@ stdenvNoCC.mkDerivation {
> [...]
> +  #
> +  # Upstream fix: https://github.com/UltimateHackingKeyboard/agent/pull/3024
> +  # (Vi is the existing makeFolderWriteableToUserOnLinux helper, hoisted).
> +  # Drop this postFixup once a release containing that fix is packaged.
> +  postFixup = ''
> +    substituteInPlace $out/opt/${pname}/app.asar.unpacked/electron-main.js \
> +      --replace-fail \
> +        'await(0,Pi.cp)(s,i,{force:!0,recursive:!0});const a=g().join(e.tmpDirectory,"doc-dev"),c=g().join(i,"doc-dev");await(0,Pi.cp)(a,c,{force:!0,recursive:!0}),t.misc("[SmartMacroCopy] done")' \

This is up to humans.
