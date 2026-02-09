From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picgo: init at 2.5.0
Date: Mon, 09 Feb 2026 05:49:47 +0000
Message-ID: <488581.rc2780742704@nixpkgs.nixlore.dev>
In-Reply-To: <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
References: <488581@nixpkgs.nixlore.dev> <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488581#discussion_r2780742704
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +        "Graphics"
> +      ];
> +      mimeTypes = [ "x-scheme-handler/picgo" ];
> +      startupWMClass = "PicGo";
> +    })
> +  ];
> +
> +  meta = with lib; {

<h6> Non-blocking nit: Not required for approval. Apply or ignore at your own discretion.</h6>
<h6>This proposed nit would be beneficial for the code in question, but it may not be directly related to the changes being made in this pull request. If it's not worth the effort to apply this, simply leave a comment stating this is best left for another pull request.</br></br>*For more information, consult Issue <a href=https://www.github.com/NixOS/nixpkgs/issues/387072>#387072</a>.*</h6>
```suggestion
  meta = {
```
Avoid [wide `with` scopes](https://nix.dev/guides/best-practices#with-scopes) in attribute sets. It's alright to repeat `lib.*` when you need it:
```nix
{
  meta = {
    license = lib.licenses.publicDomain;
    maintainers = with lib.maintainers; [ maintainer ];
  };
}
```
