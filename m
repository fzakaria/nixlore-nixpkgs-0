From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Fri, 08 Aug 2025 15:39:28 +0000
Message-ID: <431820.c3168339564@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3168339564
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I don't particularly care for my use cases. I am in the camp of using Nix to build software, then just stuffing it all into a zip file to throw at the end-users. With that, symlink or not doesn't matter too much as Greg said as the symlinks can just be dereferenced.

There are a few considerations I am thinking of:
1. For `*.exe` files that are packaged, they must have their dependent DLLs sitting next to them realistically, symlinked or not.
2. For packages are libraries with no `*.exe` files, the DLL files can be put where ever. Logically it would be `${!outputLib}/lib` I think.
3. One again for libraries, they also will have import libraries. These can just be put in `${!outputDev}/lib` I think. 
4. For packages that are both, for example curl with `curl.exe` and `libcurl.dll`. 
   -  curl.exe in `${!outputBin}/bin` obviously
   - import libraries in `${!outputDev}/lib`
   - What about libcurl.dll? For those who only need libcurl, including it in `${!outputBin}/bin` would increase the size

While curl isn't a particularly motivating example because it is a tiny program, for others the separation may be more worthwhile. So I am currently in favor of placing DLLs in `${!outputLib}/lib` and symlinking them.
