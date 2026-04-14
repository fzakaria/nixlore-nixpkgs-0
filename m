From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.ICU: avoid conflicts with the system libicucore
Date: Tue, 14 Apr 2026 13:56:34 +0000
Message-ID: <506470.r4106476297@nixpkgs.nixlore.dev>
In-Reply-To: <506470@nixpkgs.nixlore.dev>
References: <506470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506470#pullrequestreview-4106476297
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I’m still worried about the broader consequences of whatever exactly is going on here and couldn’t reproduce what we’re seeing here with a simple test program that uses `dlopen`/`dlsym` on `darwin.ICU` and links directly to Foundation, but since some other simple potential fixes didn’t seem to address things I’m okay with this being merged for now to unblock .NET in time for the freeze. I hope we’ll be able to get to the root of what’s going on here so we can avoid OS updates breaking everything for us in future, though – or worse, having to avoid building tons of libraries that happen to be in the system dyld cache.

Two‐level namespaces would be great if they always worked…

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
