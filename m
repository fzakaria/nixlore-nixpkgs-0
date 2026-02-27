From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlTestHook: use meta.badPlatforms to allow usage of lib.meta.availableOn; libpqxx: use lib.meta.availableOn to only run tests when supported
Date: Fri, 27 Feb 2026 09:33:22 +0000
Message-ID: <493674.c3971814889@nixpkgs.nixlore.dev>
In-Reply-To: <493674@nixpkgs.nixlore.dev>
References: <493674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493674#issuecomment-3971814889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether checking `hostPlatform` is actually correct. Shouldn't this be `buildPlatform`? It's a setup hook, which runs on the build platform and provides a postgresql instance for testing. It is placed in `nativeCheckInputs`, same as `postgresql` - so we will never get a version for the host platform anyway.
