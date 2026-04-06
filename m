From: "gkaganov" <gkaganov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: respect JAVA_HOME
Date: Mon, 06 Apr 2026 23:23:08 +0000
Message-ID: <507371.c4195540599@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371#issuecomment-4195540599
X-GitHub-Login: gkaganov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with overriding the JRE instead. Leaning on `JAVA_HOME` isn't compatible with having determinate, hermetic builds.
> 
> Let me investigate adding a custom `jre` option.

i understand the concern, but imo respecting $JAVA_HOME is the way to go here because
1. the maven package does as well (see above)
2. expecting the user to manually override the jre or jdk for every tool they install creates a bad UX
3. it does not break hermetic, determinate builds: this derivation does not care what the user's $JAVA_HOME is - the installed package does

if we do want to make the user manually override jdk/jre it should be in a single place that all java tools respect and it should be well documented
