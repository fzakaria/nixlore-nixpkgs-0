From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: pkgsi686Linux.openjdk is impossible to build without cache
Date: Fri, 06 Nov 2026 05:56:33 +0000
Message-ID: <583680.c6678102664@nixpkgs.nixlore.dev>
In-Reply-To: <583680@nixpkgs.nixlore.dev>
References: <583680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583680#issuecomment-6678102664
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It pulls in 32-bit `pipewire` -> `ffmpeg-headless` -> `rubberband` -> `jdk_headless`. This is what's weird here: it obviously was built (as it is in the cache, and was on my system until I removed the cache), but I have no idea how. I suspect that since `temurin-bin` is a `nativeBuildInput`, it doesn't even get evaluated when `openjdk` is in the cache, avoiding the eval error.
