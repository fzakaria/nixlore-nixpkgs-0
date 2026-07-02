From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_=EF=BB=BFmusic-assistant:_2.9.4_->_2.9.6;_go-li?= =?utf-8?q?brespot:_init_at_0.7.4?=
Date: Thu, 02 Jul 2026 16:36:54 +0000
Message-ID: <537811.rc3514676727@nixpkgs.nixlore.dev>
In-Reply-To: <537811.patch.59395418b0c0@nixpkgs.nixlore.dev>
References: <537811@nixpkgs.nixlore.dev> <537811.patch.59395418b0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537811#discussion_r3514676727
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -147,7 +147,7 @@ in
>            shairport-sync
>          ]
>          ++ lib.optionals (lib.elem "spotify" cfg.providers || lib.elem "spotify_connect" cfg.providers) [

Something like

```suggestion
        ++ lib.optionals (lib.elem "spotify" cfg.providers) [
          librespot-ma
        ]
        ++ lib.optionals (lib.elem "spotify_connect" cfg.providers) [
          go-librespot
        ]
```
