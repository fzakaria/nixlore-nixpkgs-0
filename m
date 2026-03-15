From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 15 Mar 2026 15:38:10 +0000
Message-ID: <479368.c4063245289@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4063245289
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion downloading the launcher at runtime would be fine as well. It'll update the game impurely anyway and the devices that have hytale installed are usually not the ones that need to be 100% reproducible

I wonder if having this behavior configurable would make sense or if it would just be a maintenance burden.
For example:
```nix
hytale-launcher.override {
   enableDownloadDuringBuild = true;
}
```
as an argument to the package that is set to `false` by default.
That way the `hytale-launcher` package would work out of the box and is not dependent on when it is build, while still allowing users to add the launcher during build (they could even override the `src` and add the launcher from a folder on their system to bootstrap the launcher).
