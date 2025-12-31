From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 14:28:05 +0000
Message-ID: <475183.rc2655477743@nixpkgs.nixlore.dev>
In-Reply-To: <475183.rc2655329893@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.rc2655329893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655477743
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

No it wasn't, it was created manually. Those could all use some clean-up in general.
However with multi-line strings this changes whitespaces and causes rebuilds, is it okay I do this in a follow-up PR, potentially together with the `lib.extendMkDerivation` related refactoring?
