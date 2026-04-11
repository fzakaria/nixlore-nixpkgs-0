From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/esphome: replace DynamicUser with static system user
Date: Sat, 11 Apr 2026 21:50:40 +0000
Message-ID: <508178.c4230240637@nixpkgs.nixlore.dev>
In-Reply-To: <508178@nixpkgs.nixlore.dev>
References: <508178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508178#issuecomment-4230240637
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be breaking for people using impermanence. Systemd will migrate the data from a persistent directory into a non persisted directory which effectively deletes the files on next reboot.
>
> Now arguably impermanence isnt NixOS core stuff, but it might affect enough users to warrant a release note entry.

@oddlama Added a release note in the latest push. It mentions the auto-migration and the impermanence caveat.

> It's a shame to lose DynamicUser, and also introduce a breaking change, especially since the upstream fix might be easy if only the developers know. Is it worth raising an issue at [esphome/esphome](https://github.com/esphome/esphome) ?

@tomfitzhenry I filed https://github.com/platformio/platformio-core/issues/5427 against platformio-core. The symlink issue is really platformio's path resolution, not esphome's. That said, upstream's track record on NixOS issues is "use our Docker image," so I wouldn't hold this PR for it.
