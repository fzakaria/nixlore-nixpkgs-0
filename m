From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 07:44:22 +0000
Message-ID: <586342.rc4547655870@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542597906@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542597906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4547655870
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -33,33 +43,44 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    install -Dm444 support/veusz.appdata.xml \
> +      "$out/share/metainfo/io.github.veusz.Veusz.metainfo.xml"
> +    substituteInPlace "$out/share/metainfo/io.github.veusz.Veusz.metainfo.xml" \
> +      --replace-fail '<launchable type="desktop-id">Veusz.desktop</launchable>' \
> +      '<launchable type="desktop-id">veusz.desktop</launchable>'
> +  '';
> 
>    dependencies = with python3Packages; [

Thanks for the suggestion, now I don't have to set it manually in the Preferences dialog each time I update my system. 🤣🤣🤣

...I could have just used a stable symlink via profile though. 🤔
