From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kdenlive: built-in ML Speech-To-Text and Object detection plugins currently broken
Date: Mon, 06 Apr 2026 17:42:32 +0000
Message-ID: <507330.c4193935788@nixpkgs.nixlore.dev>
In-Reply-To: <507330@nixpkgs.nixlore.dev>
References: <507330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507330#issuecomment-4193935788
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, that needs a significant rework to make it so it doesn't `pip install` things. I don't have spare capacity for that, but feel free to investigate if you're interested.

There's a built-in "Use system packages only" option that we could potentially enforce, but it would require some extra work to wrap/package Kdenlive with proper environment for that to work (Rebuild the necessary python env for it in Nix)

Also, just throwing Kdenlive into a FHS env does the trick as well (even basic `steam-run`).   
wrapped FHS env package might be sth worth offering as an interim solution fort people that use those plugins? (like with `vscode-fhs` and other packages)
