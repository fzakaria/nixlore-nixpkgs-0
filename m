From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: fix pname
Date: Fri, 08 Aug 2025 17:09:11 +0000
Message-ID: <431857.rc2263598228@nixpkgs.nixlore.dev>
In-Reply-To: <431857.rc2261571620@nixpkgs.nixlore.dev>
References: <431857@nixpkgs.nixlore.dev> <431857.rc2261571620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431857#discussion_r2263598228
X-GitHub-Login: sarahec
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

The only reason we call the derivation `code-cursor` is because another `cursor` already existed at the time this was created. The program itself is named `cursor` (hence `pname`).

I'm curious why your home-manager setup can't key off the derivation name. I"m also concerned that changing the pname will break existing integrations.
