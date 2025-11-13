From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Nim Programing Language
Date: Thu, 13 Nov 2025 03:46:25 +0000
Message-ID: <460877.c3525135773@nixpkgs.nixlore.dev>
In-Reply-To: <460877@nixpkgs.nixlore.dev>
References: <460877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460877#issuecomment-3525135773
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > [@eclairevoyant](https://github.com/eclairevoyant), Is there an existing issue (or reproducible example) for what you are describing?
> > 
> > 
> > Basically if you provide a branch reference for a dependency in the `.nimble` file, it doesn't resolve that reference into a specific commit. So even the "lockfile" is not really locked; it'll try to pull the latest commit on that branch, and fail if the branch has moved since the hash was calculated.
> 
> Ah! Ya given this input:
> 
> requires "nim >= 2.0.0"
> requires "https://github.com/daylinmorgan/hwylterm#main"
> 
> It gives:
> 
> {
>   "depends": [
>     {
>       "method": "fetchzip",
>       "path": "/nix/store/cffrjb8q5389b62vwpwqha21i4pkqnmr-source",
>       "rev": "main",
>       "sha256": "1r1k82ij1mmwnvmlprrvna9a4cn3nfk0xj5nz8ggk5mq0nkf49gc",
>       "url": "https://github.com/daylinmorgan/hwylterm/archive/main.tar.gz",
>       "packages": [
>         "hwylterm"
>       ],
>       "srcDir": "src"
>     }
>   ]
> }
> 
> The `rev` there should be pointing to a commit.
> 
> FWIW this is the output from `nnl`:
> 
> {
>   "depends": [
>     {
>       "method": "fetchzip",
>       "path": "/nix/store/cffrjb8q5389b62vwpwqha21i4pkqnmr-source",
>       "rev": "3e25dbd1fc968b7df566b9ac432f3f31ab9a9362",
>       "sha256": "1r1k82ij1mmwnvmlprrvna9a4cn3nfk0xj5nz8ggk5mq0nkf49gc",
>       "srcDir": "src",
>       "url": "https://github.com/daylinmorgan/hwylterm/archive/3e25dbd1fc968b7df566b9ac432f3f31ab9a9362.tar.gz",
>       "subDir": "",
>       "packages": [
>         "hwylterm"
>       ]
>     }
>   ]
> }

We should create a upstream buildNimblePackage for nimble projects and then buildNimPackage is for nim legacy stuff only.
