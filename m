From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bouncy-ball-3d: init at 1.0
Date: Fri, 25 Sep 2026 11:06:35 +0000
Message-ID: <566806.rc4103900260@nixpkgs.nixlore.dev>
In-Reply-To: <566806.patch.e1d3287186b2@nixpkgs.nixlore.dev>
References: <566806@nixpkgs.nixlore.dev> <566806.patch.e1d3287186b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566806#discussion_r4103900260
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bouncy-ball-3d/package.nix b/pkgs/by-name/bo/bouncy-ball-3d/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = with kdePackages; [
> +    kpackage
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    export QT_PLUGIN_PATH="${kdePackages.libplasma}/lib/qt-6/plugins''${QT_PLUGIN_PATH:+:$QT_PLUGIN_PATH}"

OK, seeing this again, maybe we should have a setup hook for kpackage that does this... But also I really want to redo the whole Qt setup hook situation...
