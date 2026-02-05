From: "devloberto" <devloberto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminneo: fix adminer devenv service when using adminneo pkg
Date: Thu, 05 Feb 2026 09:47:59 +0000
Message-ID: <486883.c3852362459@nixpkgs.nixlore.dev>
In-Reply-To: <486883@nixpkgs.nixlore.dev>
References: <486883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486883#issuecomment-3852362459
X-GitHub-Login: devloberto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You probably should replace your `package = pkgs.adminneo` by
> 
> ```nix
> package = pkgs.symlinkJoin {
>    name = "adminneo-wrapper";
>    paths = [ pkgs.adminneo ];
>    postBuild = "ln -s adminneo.php $out/adminer.php";
> }
> ```

thx, I'm gonna give this a try and will come back with feedback then.
