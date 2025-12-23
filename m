From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: support nonstandard SDK versions
Date: Tue, 23 Dec 2025 08:19:22 +0000
Message-ID: <473517.c3685677596@nixpkgs.nixlore.dev>
In-Reply-To: <473517@nixpkgs.nixlore.dev>
References: <473517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473517#issuecomment-3685677596
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a related note, you really only need to specify multiple SDK versions if you're (for instance) emulating old versions of Android. The defaults in androidenv (numLatestPlatformVersions = 1 and maxPlatformVersion = "latest") which get you exactly one platform are good enough to get you a compiler and optionally an emulator with a system image that's on the correct SDK.

I'd like to write a smoketest for this usecase since it should be a common one. You can push compileSdk forward to the latest, provided you're on a new enough Gradle plugin and build tools version.

In practice, reality is more complicated. Old Android Gradle plugins (which androidenv doesn't manage) sometimes mean you can't compile on the selected version.
