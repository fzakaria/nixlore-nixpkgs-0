From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.11] jackett: 0.22.2390 -> 0.24.1066
Date: Thu, 19 Mar 2026 20:21:34 +0000
Message-ID: <478956.c4093068558@nixpkgs.nixlore.dev>
In-Reply-To: <478956@nixpkgs.nixlore.dev>
References: <478956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478956#issuecomment-4093068558
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Doesn't disqualify backports.

True, but it also doesn't provide an especially strong reason to backport. Backports are relatively rare.

> 2. Yes, they bumped their major version twice because of the dotnet runtime bump and it builds and runs successfully. [bump1](https://github.com/Jackett/Jackett/compare/v0.22.2451...v0.23.8) and [bump2](https://github.com/Jackett/Jackett/compare/v0.23.87...v0.24.7)

Please see [Changes acceptable for release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases). If the package's functionality changed -- other than fixing a security issue -- you should show that the update is non-breaking for current setups.

> 3. True, but the one users are running is outdated and broken as well. If they were using the one from stable.

"[A]nd broken as well" -- CVE? Won't run? These are the things we look for as drivers for a backport.

> 4. Dotnet sdk was already backported and many packages use it on release-25.11
> 5. It's a leaf package as you can see from the nixpkgs review output, no other packages will break.

That's definitely a point in its favor. By the way, since it's a service with integrations, make sure you let us know that you ran the NixOS tests when backporting.

I understand this pushback can be frustrating, especially when the written docs imply one thing and common practice does another. @drupol asked for me to review because I had to do a deep dive into this recently.
