From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unityhub: 3.19.5 -> 3.22.5, finalAttrs
Date: Sat, 31 Oct 2026 05:02:26 +0000
Message-ID: <575480.rc4430612265@nixpkgs.nixlore.dev>
In-Reply-To: <575480.patch.0166594b4739@nixpkgs.nixlore.dev>
References: <575480@nixpkgs.nixlore.dev> <575480.patch.0166594b4739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575480#discussion_r4430612265
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix

what if we just kept the new filestructure intact? seems cleaner, not sure if there's any downsides to depending on it?
``` 
   mv usr $out

    # `/lib/unityhub/unityhub` is a shell wrapper that runs `/lib/unityhub/unityhub-bin`
    # which we don't need and overwrite with our own wrapper that uses the fhs env.
    makeWrapper ${finalAttrs.fhsEnv}/bin/unityhub-fhs-env $out/lib/unityhub/unityhub \
      --add-flags $out/opt/unityhub/unityhub-bin \
      --argv0 unityhub

    # This file is used by auto updater to determine whether this install is
    # a .deb, .rpm, etc. Remove this to disable the auto updater, which auto
    # downloads the update, in addition to being useless.
    rm $out/lib/unityhub/resources/
```
