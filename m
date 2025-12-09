From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] thedesk: 24.2.1 -> 25.2.2
Date: Tue, 09 Dec 2025 01:08:26 +0000
Message-ID: <441743.rc2600692747@nixpkgs.nixlore.dev>
In-Reply-To: <441743.patch.9e82842761d4@nixpkgs.nixlore.dev>
References: <441743@nixpkgs.nixlore.dev> <441743.patch.9e82842761d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441743#discussion_r2600692747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thedesk/package.nix b/pkgs/by-name/th/thedesk/package.nix
> @@ -5,65 +5,67 @@
> [...]
> -    makeWrapper ${electron}/bin/electron $out/bin/thedesk \
> -      --add-flags $out/opt/TheDesk/resources/app.asar
> +    substituteInPlace usr/share/applications/thedesk-next.desktop \
> +      --replace-fail "/opt/TheDesk/thedesk-next" "thedesk"
> +    cp --recursive usr $out
> +    mkdir $out/libexec $out/bin
> +    cp --recursive opt/TheDesk $out/libexec/thedesk
> +    ln --symbolic $out/libexec/thedesk/thedesk-next $out/bin/thedesk

I do not consider it good practise to expand those well known flags but I am not going to block this PR because of this.
