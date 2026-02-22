From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Sun, 22 Feb 2026 12:19:40 +0000
Message-ID: <470709.c3940837471@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3940837471
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this exact issue on so many statically linked out of tree packages for various projects: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3924538133

This commit didn't only break overridden packages but also anyone in the community using buildgomodule to define their own packages in flakes, e.g. https://github.com/squat/generic-device-plugin :(
