From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picgo: init at 2.5.0
Date: Mon, 09 Feb 2026 05:24:42 +0000
Message-ID: <488581.rc2780664053@nixpkgs.nixlore.dev>
In-Reply-To: <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
References: <488581@nixpkgs.nixlore.dev> <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488581#discussion_r2780664053
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +      ];
> +      mimeTypes = [ "x-scheme-handler/picgo" ];
> +      startupWMClass = "PicGo";
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple & beautiful tool for pictures uploading built by electron-vue";

```suggestion
    description = "Simple tool for uploading pictures";
```
`meta.description` cannot start with an article. Don't editorialise. The verb should come before the noun in this sentence. Consult [the manual](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description) for the full requirements.

You can also use this description as the value of the comment for the `.desktop` file, like so:

```nix
  desktopItems = [
    (makeDesktopItem {
      # ...
      comment = finalAttrs.meta.description;
      # ...
    })
  ];
```
