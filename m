From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprviz: init at 0.6.1
Date: Sat, 13 Sep 2025 09:37:34 +0000
Message-ID: <442448.rc2346243291@nixpkgs.nixlore.dev>
In-Reply-To: <442448.patch.b2bc74053fbf@nixpkgs.nixlore.dev>
References: <442448@nixpkgs.nixlore.dev> <442448.patch.b2bc74053fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442448#discussion_r2346243291
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprviz/package.nix b/pkgs/by-name/hy/hyprviz/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pango
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 hyprviz.desktop -t $out/share/applications
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
`with` before attrsets (especially `with lib`, and especially file-wide) was abused to death in the past and is now frowned upon. `lib` is just 3 letters long
