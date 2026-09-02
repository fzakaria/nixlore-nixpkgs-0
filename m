From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Wed, 02 Sep 2026 16:26:08 +0000
Message-ID: <559197.rc3916299315@nixpkgs.nixlore.dev>
In-Reply-To: <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev> <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#discussion_r3916299315
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3161,6 +3167,26 @@ assertNoAdditions {
> [...]
> +      zip
> +    ];
> +
> +    postPatch = ''
> +      substituteInPlace lua/notmuch/cnotmuch.lua \
> +        --replace 'local nm = ffi.load("notmuch")' 'local nm = ffi.load("${notmuch}/lib/libnotmuch.so")'
> +    '';
> +  };

I had to do this to get luajit to find the libnotmuch.so library. Is this the right approach? (it works)
