From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] middledrag: init at 1.4.2.4
Date: Mon, 16 Feb 2026 18:56:18 +0000
Message-ID: <477963.rc2813709309@nixpkgs.nixlore.dev>
In-Reply-To: <477963.patch.520deefe169c@nixpkgs.nixlore.dev>
References: <477963@nixpkgs.nixlore.dev> <477963.patch.520deefe169c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477963#discussion_r2813709309
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/middledrag/package.nix b/pkgs/by-name/mi/middledrag/package.nix

```suggestion
  unpackPhase = ''
    runHook preUnpack
    xar -x -f $src
    cat Payload | gunzip -dc | cpio -i
    runHook postUnpack
  '';
```
