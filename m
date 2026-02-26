From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Thu, 26 Feb 2026 17:13:50 +0000
Message-ID: <479368.c3967999072@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3967999072
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked deeply into the launcher a while back, but it was mostly around the game download as I wanted to know how the assets were downloaded since I was working on a tool for modding. In any way, at the state it was when I looked into it there was no feasible option for patching it or any flag to disable updates.
All flags I found were debug flags, same for environment variables, and as mentioned before, the current version and branch are hardcoded at compile time.

It also has hardcoded checks if the branch is `"release"` in many places, and some if the branch is `"dev"`, and using a non `"release"` or the `"dev"` branch brings many issues, with a big one being the domain it uses for getting data and the game changing

----
> Don’t the downloads require authentication now too?

From what I've seen, it only requires login to get the url for the game patch download (since it uses wharf, it updates the game incrementally), but I last checked it about a month ago, so it could have changed, but the launcher download seem fine and likely to not change, as you can go download the launcher flatpak from their website without being logged in

----
> This may mean that old releases can be downloaded in the future, and hopefully keeping older launchers functional: https://x.com/slikey/status/2024113514869071991

I'm unsure on if this will apply to the client/launcher, as the server is where modders work with, and currently they only keep the last 5 server versions in their maven.
