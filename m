From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 30 Aug 2026 15:18:24 +0000
Message-ID: <541813.rc3889743195@nixpkgs.nixlore.dev>
In-Reply-To: <541813.patch.511eba40381d@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.patch.511eba40381d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3889743195
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
> @@ -0,0 +1,61 @@
> [...]
> +          cacert
> +        ];
> +      };
> +
> +      # Go plugins are built using go install which lands in $GOPATH/bin without
> +      # .wasm extension
> +      preInstall = ''
> +        find "$GOPATH"/bin/ -type f -exec cp \{\} "./plugin.wasm" \;

```suggestion
        find "$GOPATH"/bin/ -type f -exec cp {} "./plugin.wasm" \;
```

Not sure we need to escape that.
