From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Mon, 05 Jan 2026 20:33:20 +0000
Message-ID: <475183.rc2662727445@nixpkgs.nixlore.dev>
In-Reply-To: <475183.rc2655329893@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.rc2655329893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2662727445
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-community.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-community.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildNumber = "252.28238.29";
> +
> +  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
> +
> +  meta = {
> +    homepage = "https://www.jetbrains.com/pycharm/";
> +    description = "Free Python IDE from JetBrains (built from source)";
> +    longDescription = "Python IDE with complete set of tools for productive development with Python programming language. In addition, the IDE provides high-class capabilities for professional Web development with Django framework and Google App Engine. It has powerful coding assistance, navigation, a lot of refactoring features, tight integration with various Version Control Systems, Unit testing, powerful all-singing all-dancing Debugger and entire customization. PyCharm is developer driven IDE. It was developed with the aim of providing you almost everything you need for your comfortable and productive development!";

I was thinking about this a bit, but I think it's better to do this afterwards. Even if this PR doesn't end up getting merged, I'd still try and keep this PR as minimal as possible with how much it already changes, so that we can focus on improvements separately.

Funnily enough, the lib.replaceString was already there: `comment = lib.replaceStrings [ "\n" ] [ " " ] meta.longDescription;`. Probably would need some extra trimming, but I haven't tried it.

I added a NOTE to each meta block for now and a FIXME to the `linux.nix` and README.
