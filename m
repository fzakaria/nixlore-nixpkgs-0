From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Wed, 27 Aug 2025 17:46:20 +0000
Message-ID: <435930.rc2304858916@nixpkgs.nixlore.dev>
In-Reply-To: <435930.rc2304800594@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.rc2304800594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2304858916
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -6,44 +6,46 @@
>    ...
>  }:
>  {
> -  url,
> +  name ?
> +    if appName == null || appVersion == null then null else "nextcloud-app-${appName}-${appVersion}",
> +  url ? null,

Reverted.
