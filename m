From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Fri, 19 Sep 2025 22:25:34 +0000
Message-ID: <444420.c3314020835@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3314020835
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t think it makes sense for `maptool` to pin anything other than plain `jdk` if, as you say, it works with the default

I didn't say that. The program doesn't reliably open a window when run with `jdk`, at this time. If this changes in the future, I'd gladly switch to using it.

> and you have no particular insight into what the integration decision should be

The trouble is that my ‘particular insight’ is negative, not positive. I don't know that MapTool *needs* `temurin-bin-21`; I just know that it needs a JRE and that `jdk` doesn't cut it. I haven't tested it with GraalVM or Semeru or any other JVMs that Nixpkgs ships, but I support other people trying them out and using them if they like. I selected Temurin because that's what upstream develops against and it works.

So since there's no way for me to express via the callPackages interface ‘`jre`, but don't use the default `jdk`’, the best I can do is express ‘`jre`’ and provide out-of-band advice to use the JRE that upstream develops against.

> We would only need to change the name where a package explicitly anticipates that multiple variants or versions of a dependency may be freely substituted in as public API offered to users, but where the default integration choice in Nixpkgs is _not_ appropriate as a default for that package.

Yes, this.

> I think that your proposal in [#404946 (comment)](https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3313788175) is a bad trade‐off

I don't want to get too off-topic in this thread; regardless of what I think is best, I believe all of your feedback about my comment applies to the OP's recommendation as well and you should have that debate in that issue if you want.

As far as it is relevant to this thread, I take and agree with your point that the `override` interface mixes abstract and concrete dependencies, or what you call ‘dependencies that expect injection’ and ‘monkey-patching’, and that this is unfortunate. I would also support a cleaner software-encoded separation between the two. I don't think that it follows that we should ignore the dependency inversion principle and ignore the distinction between the categories ourselves, replacing abstract dependencies with concrete ones in modules (in the software architecture sense, not the NixOS sense) that are loosely coupled to the details of the concrete implementations. I bring up #404946 because it gives us a way to avoid this while improving locality (an adjacent file is more local than `all-packages.nix`). But if you object to #404946, then I don't think that locality should be used as an argument to sacrifice dependency inversion. The former is an internal issue only, while the latter is an external one that affects the behavior of Nixpkgs as a system that other people use. We should solve our internal code-organizational issues with internal code-organizational solutions, not by changing interfaces, even if the purity of the interface in question is already somewhat suspect.

All that said, again, my feedback is non-blocking, I'm not really expecting to be able to reverse your opinion on this, and I ask only that the official advice leave space for nuance here and not leave the impression that it is now open season on any hand-written dependency injection you see.
