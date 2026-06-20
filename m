From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Sat, 20 Jun 2026 14:31:11 +0000
Message-ID: <527061.c4758503836@nixpkgs.nixlore.dev>
In-Reply-To: <527061@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#issuecomment-4758503836
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Verification: with Maven bumped to 3.9.16, `kotlin-interactive-shell` fails to build on master with the plugin resolution error above, and builds successfully with this change without changing its `mvnHash`.

This only works because the previous deps FOD is cached, if you regenerate the mvnHash you get a different one (since it still contains a copy of the default plugins).
So this change will work in most cases, but not if the FOD is rebuilt for some reason (disabled cache.nixos.org for example).
