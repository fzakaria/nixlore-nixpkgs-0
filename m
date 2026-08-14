From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains.*: move pkgs to by-name
Date: Fri, 14 Aug 2026 15:05:15 +0000
Message-ID: <551369.rc3784896452@nixpkgs.nixlore.dev>
In-Reply-To: <551369.rc3779252182@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev> <551369.rc3779252182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369#discussion_r3784896452
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -1,128 +1,67 @@
> [...]
> +  mps = lib.warnOnInstantiate "'jetbrains.mps' has been renamed to/replaced by 'jetbrains-mps'" jetbrains-mps;
> +  phpstorm = lib.warnOnInstantiate "'jetbrains.phpstorm' has been renamed to/replaced by 'phpstorm'" phpstorm;
> +  pycharm = lib.warnOnInstantiate "'jetbrains.pycharm' has been renamed to/replaced by 'pycharm'" pycharm;
> +  pycharm-oss = lib.warnOnInstantiate "'jetbrains.pycharm-oss' has been renamed to/replaced by 'pycharm-oss'" pycharm-oss;
> +  rider = lib.warnOnInstantiate "'jetbrains.rider' has been renamed to/replaced by 'rider'" rider;
> +  ruby-mine = lib.warnOnInstantiate "'jetbrains.ruby-mine' has been renamed to/replaced by 'ruby-mine'" ruby-mine;
> +  rust-rover = lib.warnOnInstantiate "'jetbrains.rust-rover' has been renamed to/replaced by 'rust-rover'" rust-rover;
> +  webstorm = lib.warnOnInstantiate "'jetbrains.webstorm' has been renamed to/replaced by 'webstorm'" webstorm;

So the workflow is I do `clion = toplevel.clion # Added 2026-08-XX`, then later the script gets run, converts it into a warning and later into a drop?

Will i need to do run it later or is this somehow done automatically for the package sets as well? If I need to do it: is it documented somewhere when exactly these need to be converted?
