From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gonic: fix writeability of paths from config
Date: Fri, 21 Nov 2025 22:13:48 +0000
Message-ID: <463848.r3494531653@nixpkgs.nixlore.dev>
In-Reply-To: <463848@nixpkgs.nixlore.dev>
References: <463848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463848#pullrequestreview-3494531653
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you! I think the best thing to do is to get rid of the DynamicUsers and run it as root, it's causing a lot of permission issues for people. Running as root should make whatever user-specified location "just work". I checked using the nixos test and since we set `RootDirectory = "/run/gonic";` and bind mount the user directories, there's not much extra the service can access.

Not sure about the cache path assertion in this case, that should not be necessary now, no? Or is there something besides the possible permission issues that requires it?
