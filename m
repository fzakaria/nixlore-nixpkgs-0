From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.11] jackett: 0.22.2390 -> 0.24.1066
Date: Thu, 19 Mar 2026 17:21:03 +0000
Message-ID: <478956.c4091918374@nixpkgs.nixlore.dev>
In-Reply-To: <478956@nixpkgs.nixlore.dev>
References: <478956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478956#issuecomment-4091918374
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Doesn't disqualify backports. 
2. Yes, they bumped their major version twice because of the dotnet runtime bump and it builds and runs successfully. [bump1](https://github.com/Jackett/Jackett/compare/v0.22.2451...v0.23.8) and [bump2](https://github.com/Jackett/Jackett/compare/v0.23.87...v0.24.7)
3. True, but the one users are running is outdated and broken as well. If they were using the one from stable. 
4. Dotnet sdk was already backported and many packages use it on release-25.11
5. It's a leaf package as you can see from the nixpkgs review output, no other packages will break. 

> Anybody using this likely lives on -unstable

This is correct but they use jackett via pkgsUnstable not live on nixos unstable fully. (speaking from [this](https://github.com/search?q=language%3ANix+jackett+-is%3Afork&type=code))

For soley this last reason I think we don't have to backport.
