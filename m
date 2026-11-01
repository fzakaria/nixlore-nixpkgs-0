From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avd-fw: 0.1 -> 0.2
Date: Sun, 01 Nov 2026 09:52:08 +0000
Message-ID: <581622.rc4434966646@nixpkgs.nixlore.dev>
In-Reply-To: <581622.patch.164f05465736@nixpkgs.nixlore.dev>
References: <581622@nixpkgs.nixlore.dev> <581622.patch.164f05465736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581622#discussion_r4434966646
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avd-fw/package.nix b/pkgs/by-name/av/avd-fw/package.nix
> @@ -27,10 +28,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      meson
>    ];
>  
> +  postPatch = ''
> +    meson rewrite kwargs set project / version '${finalAttrs.version}'
> +  '';
> +
> +  mesonBuildType = "release"; # plain by default, is this okay?

```suggestion
  mesonBuildType = "release";
```

https://github.com/NixOS/nixpkgs/blob/e1ee4848d43978cd389f6a16e10bd7414398e21a/doc/hooks/meson.section.md?plain=1#L44 documents "plain" to be the default, but there's a few packages also setting it to "release" like you did. So I'd say it's fine, and you can remove the comment.
