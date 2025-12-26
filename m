From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-mpd-cli: add mp4decrypt and MP4Box to wrapper $PATH
Date: Fri, 26 Dec 2025 05:23:56 +0000
Message-ID: <474235.rc2647568068@nixpkgs.nixlore.dev>
In-Reply-To: <474235.patch.a64297234ad4@nixpkgs.nixlore.dev>
References: <474235@nixpkgs.nixlore.dev> <474235.patch.a64297234ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474235#discussion_r2647568068
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
> @@ -49,7 +47,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      wrapProgram $out/bin/dash-mpd-cli \
>        --prefix PATH : ${
>          lib.makeBinPath [
> +          (lib.getBin bento4)
>            (lib.getBin ffmpeg)
> +          (lib.getBin gpac)
>            (lib.getBin libxslt)

```suggestion
          bento4
          ffmpeg
          gpac
          libxslt
```

`lib.makeBinPath` already chooses `"bin"` output if available.
