From: "luvvlyjude" <luvvlyjude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm: fix native-image segfault from patchelf rpath rewrite
Date: Wed, 04 Nov 2026 05:12:53 +0000
Message-ID: <578694.rc4463847922@nixpkgs.nixlore.dev>
In-Reply-To: <578694.patch.3a878b607f3a@nixpkgs.nixlore.dev>
References: <578694@nixpkgs.nixlore.dev> <578694.patch.3a878b607f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578694#discussion_r4463847922
X-GitHub-Login: luvvlyjude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -127,9 +132,13 @@ let
>  
>        dontStrip = true;
>  
> +      # patchelf --set-rpath corrupts native-image; it is patched below instead.
> +      dontAutoPatchelf = lib.optional stdenv.hostPlatform.isLinux true;

```suggestion
      dontAutoPatchelf = true;
```
Non-blocking: `lib.optional` puts `true` into a singleton list rather than just setting a bool. `autoPatchelfHook` is only added on Linux anyway, so setting `true` is enough. This matches most of the other uses in nixpkgs.
