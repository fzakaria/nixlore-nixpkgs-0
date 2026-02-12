From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprwhspr-rs: init at 0.3.20
Date: Thu, 12 Feb 2026 12:46:46 +0000
Message-ID: <486473.rc2798708821@nixpkgs.nixlore.dev>
In-Reply-To: <486473.rc2798677047@nixpkgs.nixlore.dev>
References: <486473@nixpkgs.nixlore.dev> <486473.rc2798677047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486473#discussion_r2798708821
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprwhspr-rs/package.nix b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    libxkbcommon
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/hyprwhspr-rs \
> +      --prefix PATH : ${lib.makeBinPath [ whisper-cpp ]}
> +    # default voice activation sounds
> +    install -Dm644 assets/* --target-directory $out/share/assets

Good catch, I forgot that in my review. xD
