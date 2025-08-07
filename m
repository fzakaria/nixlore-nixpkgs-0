From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: fix pname
Date: Thu, 07 Aug 2025 22:51:08 +0000
Message-ID: <431857.rc2261600260@nixpkgs.nixlore.dev>
In-Reply-To: <431857.rc2261571620@nixpkgs.nixlore.dev>
References: <431857@nixpkgs.nixlore.dev> <431857.rc2261571620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431857#discussion_r2261600260
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -40,7 +40,7 @@ in
>    commandLineArgs = finalCommandLineArgs;
>  
>    version = "1.3.9";
> -  pname = "cursor";
> +  pname = "code-cursor";

Hi @jonhermansen, and thanks for welcoming me! You're correct. I honestly don't know why the module was registered with a name different than the `pname`. 

Well, I'm working on making Cursor available through [home-manager #7644](https://github.com/nix-community/home-manager/pull/7644/files#diff-b5cc068444599778954e35c311081cc404e79f979d5daba7645db728b2f53789R90), with a focus on dynamically building the configs. However, this package never reaches that stage due to the different package name; it needs to receive `code-cursor`, whereas no information about that exists inside the package.

It would be better to fix the package itself instead of making ifs and elses on the other side. For example, in the `sourceRoot`, we don't need to use the `pname` variable, right? It's always gonna be Cursor no matter what, quite the opposite of version `${version}`. But the extract part concerns me a bit, too.

Well, I can change variables, or keep `code-cursor`, but how do I identify the correct package from its `pname` (or any other variable)? What do you think I should do next?
