From: "fusion44" <fusion44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartApplication: add workspace-package-config.py
Date: Mon, 27 Oct 2025 16:14:11 +0000
Message-ID: <454169.c3452134237@nixpkgs.nixlore.dev>
In-Reply-To: <454169@nixpkgs.nixlore.dev>
References: <454169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454169#issuecomment-3452134237
X-GitHub-Login: fusion44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workspace part is working well, thank you!

Using the Jaspr CLI is a different story though. The binary builds, but there are a couple of problems that need to be addressed from Jaspr and webdev side before it can work well in Nix environments. I've opened an issue at the webdev repo about it. They've already made some changes, but it's not released yet and it's not enough to address all issues.

https://github.com/dart-lang/webdev/issues/2698

The TL;DR is that webdev starts its own dart process, and doesn't forward `--no-pub` and thus fails when trying to get the dependencies. The Dart team is aware of if now, and they hinted that they want to make some architectural changes to make it easier.

I'm using a workaround by building my (fully client side) web app locally in my dev environment and commit the build files to the repository instead of building it in Nix.
