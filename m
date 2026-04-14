From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Tue, 14 Apr 2026 19:00:44 +0000
Message-ID: <503416.rc3081756623@nixpkgs.nixlore.dev>
In-Reply-To: <503416.rc3081111103@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev> <503416.rc3081111103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#discussion_r3081756623
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  preInstall = ''
> +    mkdir -p "$out/share/icons/hicolor/scalable/apps"
> +    cp -r resources/icons "$out/share"
> +    cp resources/wayle-settings.svg "$out/share/icons/hicolor/scalable/apps"
> +  '';
> +  postInstall =
> +    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
> +      # bash

Zed doesn't seem to support language injection comments

https://github.com/user-attachments/assets/90d0d566-b069-4a2d-8090-c308fccf76f2

Perhaps you are confused? These comments hint treesitter to highlight strings as another language (thus language injections). Zed already does that for `buildPhase` (or simillar), but not if there is any prefix (e.g. `lib.optionalString`). This is how it works in Neovim

https://github.com/user-attachments/assets/cf6aaa2f-cbd3-4b9e-9b39-473df95dcf77
