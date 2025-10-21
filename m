From: "josvazg" <josvazg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: Go 1.25 fails to link on MacOS for certain libraries
Date: Tue, 21 Oct 2025 09:07:48 +0000
Message-ID: <450645.c3425538766@nixpkgs.nixlore.dev>
In-Reply-To: <450645@nixpkgs.nixlore.dev>
References: <450645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450645#issuecomment-3425538766
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `CGO_ENABLED=0` does not work on Linux, as a workaround when you want to run on both Linux and Mac (ARM at least) you can apply  `CGO_ENABLED=0` & `BUILD_TAGS='netgo,osusergo'` only under MacOS, leaving default settings on Linux. This seems to fix MAc and still allow you to run test with -race

On the other hand this issue **breaks the build reproducibility promise** on at least one platform.
