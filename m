From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: misc fixes for new default standalone build
Date: Thu, 13 Nov 2025 15:52:58 +0000
Message-ID: <461265.rc2524006428@nixpkgs.nixlore.dev>
In-Reply-To: <461265.rc2523842383@nixpkgs.nixlore.dev>
References: <461265@nixpkgs.nixlore.dev> <461265.rc2523842383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461265#discussion_r2524006428
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -338,37 +368,8 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstallCheck
>    '';
>  
> -  postInstall = ''

They already are though?

```
~/nixpkgs/fish [fish-fix-4.2.0] $ cat result/share/fish/functions/__fish_anypython.fish
# localization: skip(private)
function __fish_anypython
    echo /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13
    return 0
end
```

This commit patches the build input, which is where these files come from.
