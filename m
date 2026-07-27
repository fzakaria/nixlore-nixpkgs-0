From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Mon, 27 Jul 2026 04:08:39 +0000
Message-ID: <531390.rc3654333447@nixpkgs.nixlore.dev>
In-Reply-To: <531390.patch.023cd6adce56@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev> <531390.patch.023cd6adce56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#discussion_r3654333447
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    mkdir -p $out/lib/udev/rules.d
> +    cat > $out/lib/udev/rules.d/59-vial.rules << RULES
> +    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{serial}=="*vial:f64c2b3c*", MODE="0660", GROUP="plugdev", TAG+="uaccess"
> +    RULES
> +
> +    mkdir -p $out/share/applications
> +    cat > $out/share/applications/entropy.desktop << DESKTOP
> +    [Desktop Entry]

Use makeDesktopItem instead
