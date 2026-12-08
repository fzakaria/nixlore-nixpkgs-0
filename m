From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mornye: init at 5.3.1
Date: Tue, 08 Dec 2026 10:21:10 +0000
Message-ID: <589649.rc4839246551@nixpkgs.nixlore.dev>
In-Reply-To: <589649.patch.a684132f58f4@nixpkgs.nixlore.dev>
References: <589649@nixpkgs.nixlore.dev> <589649.patch.a684132f58f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589649#discussion_r4839246551
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mornye/package.nix b/pkgs/by-name/mo/mornye/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      gst_all_1.gst-plugins-bad
> +      gst_all_1.gst-libav
> +    ];
> +
> +  extraInstallCommands = ''
> +    mkdir -p "$out/share/applications"
> +    cat > "$out/share/applications/mornye.desktop" <<'DESKTOP'
> +    [Desktop Entry]

you can use [makeDesktopItem](https://noogle.dev/f/pkgs/makeDesktopItem/) here. We want to keep as much code/logic as possible in the nix language here, as opposed to stuffing it in the string field `extraInstallCommands`.
