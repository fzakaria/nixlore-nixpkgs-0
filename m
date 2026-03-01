From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ftl-profile-editor: init at 2020-07-10
Date: Sun, 01 Mar 2026 15:54:36 +0000
Message-ID: <451682.rc2869275719@nixpkgs.nixlore.dev>
In-Reply-To: <451682.rc2868370199@nixpkgs.nixlore.dev>
References: <451682@nixpkgs.nixlore.dev> <451682.rc2868370199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451682#discussion_r2869275719
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/ftl-profile-editor/package.nix b/pkgs/by-name/ft/ftl-profile-editor/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/FTLProfileEditor
> +    install -Dm644 target/FTLProfileEditor.jar $out/share/FTLProfileEditor
> +
> +    makeWrapper ${lib.getExe' jre "java"} $out/bin/FTLProfileEditor \
> +      --add-flags "-jar $out/share/FTLProfileEditor/FTLProfileEditor.jar"
> +  '';

not sure how i missed that - thanks :) especially for the review!
