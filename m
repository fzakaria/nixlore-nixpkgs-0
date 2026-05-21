From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] maven: 3.9.12 -> 3.9.16
Date: Thu, 21 May 2026 23:04:28 +0000
Message-ID: <497416.c4513462800@nixpkgs.nixlore.dev>
In-Reply-To: <497416@nixpkgs.nixlore.dev>
References: <497416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497416#issuecomment-4513462800
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to rebuild a random java package and selected kotlin-interactive-shell. This package builds fine on master branch, but fails on this branch with:

> [ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.4.0 or one of its dependencies could not be resolved:
> [ERROR]       Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.4.0 has not been downloaded from it before.
     

There's this great article I read called [Wrapping Elephants in Snowflakes ](https://britter.dev/blog/2025/01/02/gradle-nix/)that taught me a lot about Nixpkgs and using it for Java builds. I think we need to write one called "Wrapping ~~Feathers~~ _Oak Leaves_ in Snowflakes" that explains the equivalent concepts for Maven.

`buildMavenPackage` doesn't work exactly the same, but it does create a FOD based upon the recorded-via-MiTM dependency list. It seems like the normal way to update the FOD is to:

1. Set `mvnHash = "";`
2. Run a build and have it complain about the hash not matching
3. Set `mvnHash` to the copied, expected hash 
4. Run the build again and it should work

The problem -- I'm looking at `fop`, but it looks like `kotlin-interactive-shell` is showing the same symptoms -- is that the updated Maven package causes a change in the required JARs in `fop`'s FOD, thus the `artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.4.0 has not been downloaded` message.

So, until we figure out a smarter way to do it, it looks like (some? all?) packages using `maven` and `buildMavenPackage` will need to update `mvnHash` whenever the `maven` package is updated.

The following PR _should_ demonstrate that updating `mvnHash` fixes both `fop` and `kotlin-interactive-shell`:

* PR #522831 

Update: This behavior is documented in the [Stable Maven plugins](https://nixos.org/manual/nixpkgs/stable/#stable-maven-plugins) section of the Nixpkgs Manual.
