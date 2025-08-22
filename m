From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix structuredExtraConfig
Date: Fri, 22 Aug 2025 16:54:27 +0000
Message-ID: <431115.c3215008784@nixpkgs.nixlore.dev>
In-Reply-To: <431115@nixpkgs.nixlore.dev>
References: <431115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431115#issuecomment-3215008784
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got bit by this too!

There were two ways to change the config:
- set boot.kernelPatches (with extraStructuredConfig) or pass kernelPatches to the buildLinux function.
- provide the structuredExtraConfig parameter to the buildLinux function

The two parameters don't conflict. The kernelPatches arguments are documented correctly as mentioned by @dnr. I don't see any documentation about the structuredExtraConfig parameter except on wikis[1]. I am guessing the reporter just got confused because it's confusing. This change was rushed and there was no reason to merge it into 25.05. At the least #432497 needs to go into 25.05 too.

[1] https://nixos.wiki/wiki/Linux_kernel#Custom_configuration where it shows correct use of structuredExtraConfig but not an example for kernelPatches with extraStructuredConfig.
