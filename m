From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Sun, 02 Nov 2025 19:13:35 +0000
Message-ID: <449037.c3478201140@nixpkgs.nixlore.dev>
In-Reply-To: <449037@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#issuecomment-3478201140
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding on with a comment here:

https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-3477880801

> I'd like to see the gradle wrapper reworked to allow more control of the gradle derivation that it is wrapping. Right now you can only override [the arguments to the derivation](https://github.com/NixOS/nixpkgs/blob/3f22659254df725d91db50d01ee8ffab38e6aece/pkgs/development/tools/build-managers/gradle/default.nix#L138-L160). But overriding the attributes with overrideAttrs seems to be impossible while wrapping gradle.

> The [wrapFunction](https://github.com/NixOS/nixpkgs/blob/daf6dc47aa4b44791372d6139ab7b25269184d55/pkgs/top-level/all-packages.nix#L7430) used to be exposed for 25.05 but its no longer there in unstable now. But honestly I'd rather do pkgs.gradle-wrapped.override { gradle = ... } than do something like pkgs.wrapGradle ... because the former is more idiomatic.

We should be able to make this usecase work too.
