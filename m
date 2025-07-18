From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk-17: fix build
Date: Fri, 18 Jul 2025 02:10:03 +0000
Message-ID: <425814.c3086427219@nixpkgs.nixlore.dev>
In-Reply-To: <425814@nixpkgs.nixlore.dev>
References: <425814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425814#issuecomment-3086427219
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to understand whats going on and I'm confused what this PR does. Does the `export BOOT_JDK` have the desired effect or does it just export an empty variable?

What is the reason for the change in the configure args escaping?

---
EDIT: I think I figured it out and I believe the changes in this PR aren't correct, at least not all the way. The reason `BOOT_JDK` now needs to be `export`ed is because due to `__structuredAttrs` its not passed as an environment variable anymore, but instead as a shell variable directly. IMO the better fix would be to move it to `env.BOOT_JDK` instead.

I also think its better to `export NIX_CONFIGURE_FLAGS="$configureFlags"` instead of directly referencing them in the `sed` command, because if a `|` somehow ever ends up in the configure flags the sed command will break. This can be solved by substituting the way this was originally done via an environment variable, ie `NIX_CONFIGURE_FLAGS`
