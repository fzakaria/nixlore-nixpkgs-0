From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMG unpack hook extracts APFS stream files, breaking bundle signatures on macOS
Date: Wed, 09 Sep 2026 17:48:11 +0000
Message-ID: <561556.c5606277602@nixpkgs.nixlore.dev>
In-Reply-To: <561556@nixpkgs.nixlore.dev>
References: <561556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561556#issuecomment-5606277602
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, 7zip docs only mention `-sns-` applying to Windows/NTFS, and the code is a [spaghetti shitshow](https://github.com/ip7z/7zip/blob/main/CPP/7zip/UI/Common/ArchiveCommandLine.cpp) (see `NKey::kAltStreams` in that code, I traced it to [this](https://github.com/ip7z/7zip/blob/0766b733fe3e06dd2a7f9a3cfbf2108ac73abd17/CPP/7zip/Archive/ApfsHandler.cpp#L1517) at most), but I tested with reverting the PR above and adding `-sns-` in the setup hook, and it does appear to work for APFS (in the case of bbedit).


> Several packages currently work around this individually with:
> 
> ```
> postUnpack = "find . -name '*:com.apple.*' -delete";
> ```

That's not a thing in nixpkgs, but this is:

https://github.com/NixOS/nixpkgs/blob/9db0983ad2767250bfa9a5998ad96f2f63617b34/pkgs/by-name/pr/proxyman/darwin.nix#L26

Not sure why the "dangerous" symlinks are needed (`-snld`) in this case.
