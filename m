From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: upgrade to zulu25
Date: Tue, 23 Sep 2025 17:14:22 +0000
Message-ID: <444844.c3324899139@nixpkgs.nixlore.dev>
In-Reply-To: <444844@nixpkgs.nixlore.dev>
References: <444844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444844#issuecomment-3324899139
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix and gradle don't mix. I once created a Nix package which build a java program from source, and it was a royal pain.

How long ago? It has gotten much easier since about January 2025. See: https://britter.dev/blog/2025/01/02/gradle-nix/
I can make a package from a typical gradle build in about 1/2 hour. You just have to run the `$(nix build .#<packge-name>.mitmCache.updateScript --print-out-paths)` step to create the `deps.json` file and add it to `git` before doing the main build.

But it might be more difficult if there are issues with `jpackage` or the Gradle badass-jlink-plugin which calls jlink/jpackage.

> In contrast, I just modified the package to use the bundled Temurin JDK by using `buildFHSEnv` , and it seems to work. It would require more thorough testing since it's quite a drastic change, but it looks promising. There's no longer a need to mess around with modules, so the package is simpler, and we can skip the JDK migrations.
>
> See https://gist.github.com/emmanuelrosa/ec8a22a978a50bda5f9157edb04ff8af

Oh that's cool. I will check it out. But if possible it's probably better to not pull in yet another JDK binary into the Nix store, so hopefully we can get he JDK migrations working.  (I don't mind spending time on it because I need to learn how this stuff works and some Nixpkgs updates need to happen anyway.)
