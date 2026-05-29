From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Fri, 29 May 2026 18:44:05 +0000
Message-ID: <519313.rc3326286042@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3325860018@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3325860018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3326286042
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -84,6 +86,8 @@ let
>          # github and nvidia use different compression algorithms,
>          # use an invalid file extension to force detection.
>          extension = "tar.??";
> +        # do not try to retry 4xx errors
> +        curlOptsList = [ "--no-retry-all-errors" ];

> By default curl does not return an error for transfers with an HTTP response code that indicates an HTTP error, if the transfer was successful. For example, if a server replies 404 Not Found and the reply is fully received then that is not an error. When [--retry](https://curl.se/docs/manpage.html#--retry) is used then curl retries on some HTTP response codes that indicate transient HTTP errors, but that does not include most 4xx response codes such as 404.

`fetchurl` uses `--retry 3 --retry-all-errors`, but 404 isn't considered a failure if I'm reading the documentation correctly.

EDIT: looks like "by default" means the situation where `retry-all-error` hasn't been applied. So this comment is wrong.
