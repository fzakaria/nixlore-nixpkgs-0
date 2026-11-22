From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify `meta.platforms` advice for new packages in pkgs/README.md#meta-attributes
Date: Sun, 22 Nov 2026 03:32:07 +0000
Message-ID: <591528.c7073599799@nixpkgs.nixlore.dev>
In-Reply-To: <591528@nixpkgs.nixlore.dev>
References: <591528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591528#issuecomment-7073599799
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a good idea for clarification as there are a few points of confusion I see often.

My usual take on it is to set `meta.platforms` to whatever upstream supports. 

One point of confusion I often see is setting `meta.platforms` to the `meta.platforms` of the compiler that builds the package, but this is almost always wrong. If confuses the concepts of "buildPlatform" and "hostPlatform". 

The rustc package solves this by having a `rustc.targetPlatforms` which is the equivalent list of "all platforms rustc can build for." While setting to `rustc.meta.platforms` is saying "all platforms rustc itself can run on," which there are almost no packages where this is something useful to say (except for maybe packages like Cargo and rust-bindgen that run on the buildPlatform).
