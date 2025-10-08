From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdfarranger
Date: Wed, 08 Oct 2025 20:25:16 +0000
Message-ID: <449804.c3383105626@nixpkgs.nixlore.dev>
In-Reply-To: <449804@nixpkgs.nixlore.dev>
References: <449804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449804#issuecomment-3383105626
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisect says that an imagemagick update is to blame:
```
# possible first bad commit: [8d3793dea975e6b46f053ae2c33c02e40a8f53ee] imagemagick: 7.1.2-4 -> 7.1.2-5
# possible first bad commit: [3af3007b86fa43d8f604849c0b4ef38d8b93597e] nixos/gpu-screen-recorder: Use getExe instead of building paths (#448499)
# possible first bad commit: [e8485c700cd060d751d9208bb6440ae9a7b580df] python3Packages.jupyterhub: 5.3.0 -> 5.4.0 (#449218)
# possible first bad commit: [75cb7d9bd79cee65347de3c40850f6f3ec4e7eaa] imagemagick: 7.1.2-3 -> 7.1.2-4 (#449167)
# possible first bad commit: [b5125315ff9b87f7bb052f736ce5cf7fe6ba06d3] imagemagick: 7.1.2-3 -> 7.1.2-4
```
unfortunately the 7.1.2-4 tag of imagemagick was removed from the internet, so I had to skip some commits in between.
