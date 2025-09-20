From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 10:37:30 +0000
Message-ID: <444420.c3314887393@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3314887393
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The trouble is that my ‘particular insight’ is negative, not positive. I don't know that MapTool _needs_ `temurin-bin-21`; I just know that it needs a JRE and that `jdk` doesn't cut it. I haven't tested it with GraalVM or Semeru or any other JVMs that Nixpkgs ships, but I support other people trying them out and using them if they like.

The fact that there are differences, that are relevant to MapTool, between all of these means that the abstraction "any `jdk`" isn't enough. You need a new abstraction "any `jdk_with_certain_properties`". Now, if these properties are specific to MapTool, then we end up at `jdk_maptool`.

It's not a useful abstraction to have, though, because it is not defined anywhere in a way like "X, Y and Z *are* `jdk_maptool`".

As long as that's not the case, I think the *best* thing to do is actually to use `temurin-bin-21`. It doesn't matter whether there are other jdks that *might* work. It matters that this *does* work.

(I'm not even sure whether `jdk` *is* the abstraction above, or whether that would be "any *JRE*", where `jdk` is only one implementation of it. If that's the case, my case is even stronger, because the abstraction "any JRE" is apparently nowhere defined anway)

> I selected Temurin because that's what upstream develops against and it works.

That in itself is quite a strong argument for any kind of `temurin-...` argument to begin with. "Upstream expects Termurin, but I might override it with something else"?
