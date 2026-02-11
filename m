From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: wrap app binary into bin on darwin
Date: Wed, 11 Feb 2026 14:58:49 +0000
Message-ID: <489379.c3884995820@nixpkgs.nixlore.dev>
In-Reply-To: <489379@nixpkgs.nixlore.dev>
References: <489379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489379#issuecomment-3884995820
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This sounds like a crude method: isn't the location of those files determined by some property in the app bundle?

I guess on darwin the system may use `argv[0]` to locate the `Info.plist` (via relative path) to resolve the `CFBundleIdentifier`. Running via symlink could make it fail to find the `Info.plist`, thus leading to different behavior.
