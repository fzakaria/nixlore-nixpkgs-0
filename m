From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Mon, 05 Jan 2026 20:52:47 +0000
Message-ID: <475183.rc2662775019@nixpkgs.nixlore.dev>
In-Reply-To: <475183.rc2655329893@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.rc2655329893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2662775019
X-GitHub-Login: MattSturgeon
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

Yeah, addressing this separately is fine.

If it already has a `replaceStrings` the it's probably a trailing newline from the end of the indented string causing the rebuild, so a `trim` should solve this.
