From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: increase the maximum length of test logs
Date: Mon, 04 Aug 2025 13:18:11 +0000
Message-ID: <430767.c3150681478@nixpkgs.nixlore.dev>
In-Reply-To: <430767@nixpkgs.nixlore.dev>
References: <430767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430767#issuecomment-3150681478
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry @eli-schwartz – that was very much a sentence written for the context of Nixpkgs maintenance rather than Meson maintenance :) In our case, we have the unstructured build log, and the final outputs if the build is successful, and nothing else. Keeping the build directory around after failure is possible, but requires interactive intervention and isn’t an option on our public CI like ofborg and Hydra (they would be too big to keep around, anyway).

More structured build artefacts separate from outputs would of course be nice, but this is what we have to work with. The result is that a failed build where Meson doesn’t print any error logs (before we added `--print-errorlogs`) does not give us very helpful information and requires annoying manual to work to even start diagnosing the problem. Discovering that GoogleTest in at least some configurations doesn’t deign to repeat the logs from failed tests at the end of the output is how I ended up finding `--max-lines` and making this PR.

A lot of this is of course our fault and the legacy of a design from before modern CI artefact and structured tracing systems, but it means that we would generally like build tools to print all the context they have in the case of failure. I can understand why `--print-errorlogs` would truncate – although, if it’s truncating for the convenience of interactive use, then it seems like it’d be good to turn it on by default, too – but in our case we want a `--really-print-errorlogs` that just dumps the whole thing in case of failure.

We could adjust our Meson test hook to detect the failure case and `cat` the log, but it seems like it would be better for Meson – which already has the logic to decide when test logs ought to be printed, and already keeps track of where they are – to be able to do it for us, which it can… as long as there’s a cap on how many lines you’ll ever need. I agree that `--max-lines` doesn’t seem that useful other than for a hack like this and would not complain if it was replaced with something that more directly achieves our goal here. But this works, at a pinch.
