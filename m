From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Fri, 05 Dec 2025 13:39:47 +0000
Message-ID: <466331.rc2592731211@nixpkgs.nixlore.dev>
In-Reply-To: <466331.rc2592693337@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev> <466331.rc2592693337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#discussion_r2592731211
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -390,13 +367,74 @@ rec {
> [...]
> +    _pycharm-oss
> +  );
> +
> +  pycharm-professional = lib.warnOnInstantiate "'jetbrains.pycharm-professional' has been renamed to/replaced by 'jetbrains.pycharm'" _pycharm;
> +
> +  writerside =
> +    lib.warnOnInstantiate
> +      "jetbrains.writerside: Writerside has been discontinued by Jetbrains and is not receiving updates. It will be removed in NixOS 26.05."

That's why I asked, I'm not super familiar with how deprecations and removals are handled yet. This would mean I change it to "removed in NixOS 26.11" and change the warning into a throw for 26.05?
