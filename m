From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: import attrsets with `.outPath` as paths
Date: Mon, 20 Apr 2026 15:03:56 +0000
Message-ID: <509749.c4281954385@nixpkgs.nixlore.dev>
In-Reply-To: <509749@nixpkgs.nixlore.dev>
References: <509749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509749#issuecomment-4281954385
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki i would argue that `imports = [ pins.foo ];` should actually work out of the box, whether or not it is IFD. for the use-case of pins, it's rarely going to be actually built, so it won't have an impact on average.

if this is what the user wrote they either (a) know what they're doing and don't care about IFD, or (b) are misunderstanding how modules work and think that, for example, `imports = [ pkgs.nginx ]` is how you import the nginx module (in which case they'll get a different, better error once it's imported).

not allowing this adds a lot of unnecessary friction for new users of `npins` that probably don't care about the implementation detail and wouldn't understand why doing `import pins.foo` works in one of their project, but for some reason it doesn't work on NixOS/home-manager/etc. it also fails with a message that completely misdirects the user, so unless they can piece together:

- the pins returns by npins aren't actually just paths, they're attribute sets
- sometimes that set is treated into a path/string
  - `builtins.import`, `builtins.toString`, `builtins.throw`, `builtins.trace` etc. treats it as a path/string
  - the module system's `imports` doesn't
- using string coercion/interpolation, they can somehow turn that set into a string with the right path

(note that, given the current error message, they also will be virtually unable to quickly find an answer without stumbling on this thread or a similar one, since the fact that `outPath` gets implicitly converted to a path object is pretty niche knowledge, and they'll most likely just copy `"${pins.foo}"` from somewhere on the internet and not understand why it's any different, or even possibly doubt/break their mental model of nix)

they won't understand why they're getting weird messages about non-existent options, and they'll just wonder why npins is seemingly so much harder to use than just `<channels>` (or even flakes from some pov?) when what was promised was simplicity.

(note that i made all these points about `imports = [...]`, but currently `pkgs.callPackage` has exactly the same behavior and i just ran into it and wondered if i was hallucinating when `trace (callPackage foo {})` and `callPackage (trace foo) {}` both returned `"/nix/store/...-source"`, before remembering about this thorn in my side)
