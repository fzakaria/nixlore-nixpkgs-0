From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Sat, 11 Oct 2025 19:06:49 +0000
Message-ID: <451068.rc2423091774@nixpkgs.nixlore.dev>
In-Reply-To: <451068.rc2423090394@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev> <451068.rc2423090394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#discussion_r2423091774
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    # copy data and guest_server into parent folder
> +    cp -r $out/share/winboat/resources/data $out/share/winboat/data
> +    cp -r $out/share/winboat/resources/guest_server $out/share/winboat/guest_server
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/winboat \
> +      --add-flag "$out/share/winboat/resources/app.asar" \
> +      --suffix PATH : "${usbutils}/bin" \
> +      ''${gappsWrapperArgs[@]}

true, I had them lined up in my config but forgot to port it in here. Will also add the flags for NIXOS_OZONE_WL
