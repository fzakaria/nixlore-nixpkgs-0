From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Tue, 06 Oct 2026 16:05:16 +0000
Message-ID: <566366.rc4197641232@nixpkgs.nixlore.dev>
In-Reply-To: <566366.patch.29d49faeb20a@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.patch.29d49faeb20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4197641232
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 durdraw.ini -t $out/share/durdraw
> +    cp -r themes examples $out/share/durdraw/
> +  '';
> +
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];

From what I can see durdraw doesn't use pytest so this line isn't needed.,

https://github.com/durdraw/durdraw/blob/bacad9c4c3254ca9ffc95122b899e1d3293b063c/test/durdraw/test_log.py#L1-L8
