From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Mon, 22 Sep 2025 07:45:29 +0000
Message-ID: <442479.c3317397788@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3317397788
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how do we go about this?

We still need to locate the piece of code that you say interprets `;` as a shell `;`, because that's indubitably a bug, and it seems local, and fixing it will already treat the symptom. The "list-valued `-D`s" already are safe-enough in `cmakeFlags`, as long as we don't `sh -c "... ${cmakeFlags}"`

Then, each of those monkey-patched `setup.py` scripts is also bogus, because it either only reads the environment-exported `cmakeFlags`, or the JSON-exported `cmakeFlags`, but never the dynamically populated bash list. Devising a local solution for this would also help with the future (ongoing? let's pretend and call it "ongoing") migration to `__structuredAttrs`. Without changing much, and without touching the python or cmake hooks that are deep in the bootstrap chain, you could `makeSetupHook ...` anew, and prepare a bash function that would move things from `cmakeFlagsArray` to somewhere an external process can read (the environment, or the JSON). Each time you add a word or a line to the environment, you'd also remove it from the bash list, to ensure there's no duplication. Then we can have those specific setup-py-monkey-patching packages import your hook, and run the helper function sometime before the configuration phase. That's all still stateful and somewhat ugly, but hopefully a step towards untying our hands.
