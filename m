From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: 11.21 -> 11.23
Date: Sun, 29 Nov 2026 13:29:22 +0000
Message-ID: <590608.c7256575205@nixpkgs.nixlore.dev>
In-Reply-To: <590608@nixpkgs.nixlore.dev>
References: <590608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590608#issuecomment-7256575205
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I’m going to be updating this to 11.23 and pushing some additional fixes. Wine 11.23 adds upstream support for aarch64-darwin. I’d like to backport this update to 26.11, so Darwin users still have Wine support. I’ve been carrying the required build changes locally, but I never bothered to open a PR because upstream Wine was broken.~~

No I’m not. What finally landed requires changes to the build process we can’t accommodate. For one, it requires a flag only ld-prime appears to implement. It also [requires](https://gitlab.winehq.org/wine/wine/-/wikis/MacOS-Building/ARM64-Provisioning-Profiles) an entitlement available to a paid developer accounts. The entitlement requirement may be weakened in the future (to only requiring a free developer account), but we can’t sign binaries with developer certificates. There’s just no good way to do that in Nixpkgs.
