From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cryptsetup: make systemd token modules discoverable
Date: Tue, 06 Jan 2026 13:08:01 +0000
Message-ID: <477048.rc2664871234@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048#discussion_r2664871234
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -11,6 +11,8 @@
>    popt,
>    nixosTests,
>    libargon2,
> +  systemd,
> +  withLuks2ExternalTokens ? true,

```suggestion
  withLuks2ExternalTokens ? !stdenv.hostPlatform.isStatic,
```
