From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: fix build failure on ffmpeg version 7.1.1
Date: Fri, 30 Jan 2026 15:31:39 +0000
Message-ID: <485356.rc2746816757@nixpkgs.nixlore.dev>
In-Reply-To: <485356.patch.c90394bd7b97@nixpkgs.nixlore.dev>
References: <485356@nixpkgs.nixlore.dev> <485356.patch.c90394bd7b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485356#discussion_r2746816757
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -497,6 +497,12 @@ stdenv.mkDerivation (
>            hash = "sha256-Ixkf1xzuDGk5t8J/apXKtghY0X9cfqSj/q987zrUuLQ=";
>          })
>        ]
> +      ++ optionals (lib.versionAtLeast version "7.1.1" && lib.versionOlder version "7.1.2") [

```suggestion
      ++ optionals (lib.versionAtLeast version "7.1.1" && lib.versionOlder version "7.1.3") [
```

The commit is not backported till 7.1.3 (in upstream as `e86132d237b3777cdf47b3a73d55a78621bd8dce`). I can’t comment on the appropriate lower-bound, though.
