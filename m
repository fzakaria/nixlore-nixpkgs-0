From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Sat, 11 Oct 2025 15:57:18 +0000
Message-ID: <450570.c3393446678@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3393446678
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry if it came across as authoritative, @bjornfor. I think it is generally better for PRs to have a clear yes‐or‐no outcome rather than stalling out indefinitely, but I also recognize that we currently do not have clear criteria for when those judgement calls can be made, and I also wouldn’t want to override community consensus.

In this case, my core argument is: **CMake’s version compatibility mechanism already offers us the ability to pin the behaviour of old versions down to 3.5.** It requires a single flag to do so, which is no more complicated than switching the `cmake` dependency to a versioned pin would be. Therefore, this PR would not eliminate the need to do these version‐pinning fixes – the fallout consists almost entirely of needing to pin a version, which would still be required after this PR – and would not make the fixes being done any simpler, and so there is no reason to go against the written guideline against packaging multiple versions. It did not seem like this was taken into full consideration in the discussion, so I hoped that explaining CMake 4’s native compatibility mechanism with CMake 3 versions back to 2016 would clarify why this copied package does not seem necessary and would not mitigate the fallout more than our existing options.

If you feel that CMake’s built‐in version compatibility is inadequate to meet the need then that would be a counterargument here. For instance, if there were a meaningful number of packages that depended on the actual behaviour of CMake versions older than 3.5 from a decade ago, rather than simply having an outdated pin, then the old version would add value that cannot be achieved with the compatibility flag. My experience from having put weeks of work into the CMake 4 migration with a few other contributors was that we only ran into one or two packages like this, and the fixes to the CMake files were trivial in those cases and already sent upstream by others, so the “effective fallout” was very limited and wouldn’t meet our usual bar – the packages we ran into only required “pinning” down to CMake 3.5 or 3.10, with very few exceptions.

If more people run into cases like these, though, then there would be an argument to assess the trade‐off of the burden of patching them vs. the maintenance of two CMake packages and the likely addition of unnecessary pins to it across the tree that would complicate future clean‐up. Again, though, my judgement here was based on my perception that, in the cases I have seen, *we can already pin CMake 3 behaviour* without any additional package and as simply as pinning a dependency would be, and so the practical need this package would add is already being met.
