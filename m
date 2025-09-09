From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate kmymoney and alkima to by-name
Date: Tue, 09 Sep 2025 22:41:58 +0000
Message-ID: <439244.c3272502332@nixpkgs.nixlore.dev>
In-Reply-To: <439244@nixpkgs.nixlore.dev>
References: <439244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439244#issuecomment-3272502332
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`alkimia` still doesn't evaluate after applying the first commit. Do you see why?

```shell
$ nix-build -A alkimia
error:
       … while calling the 'abort' builtin
         at lib/customisation.nix:322:7:
          321|     else
          322|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          323|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "knewstuff" at pkgs/by-name/al/alkimia/package.nix:13'
```
