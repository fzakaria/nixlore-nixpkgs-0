From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Sat, 13 Jun 2026 23:52:51 +0000
Message-ID: <526033.c4700148103@nixpkgs.nixlore.dev>
In-Reply-To: <526033@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#issuecomment-4700148103
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for a drive-by comment, but if we just need glibc, could that be added to the $PATH instead of the whole store?

glibc is just one symptom, but in reality nsjail will not have access to any of you dev environment either. Let's say you need to run a python script in agy - it will fail. agy automatically propagates your real $PATH to nsjail, but everything in $PATH is a symlink to /nix/store

> I have an intuition that giving it /nix/store and letting it find random things could also be a source of bugs/unexpected behavior (like having an expected version of something in my real $PATH, but agy picks some random path. Though I could very well not be grokking how it all comes together.

I understand why it might look that way, but no. This is a workaround basically. We are adding literally /nix/store to the end of $PATH. If you do `ls /nix/store` you can see that every file there is prefixed by hash, for example `/nix/store/x1ir0lv344fbi2s5pddkjkjzh600wkzc-code-1.122.1-bwrap`, so if your concern that you want to run a script named `x1ir0lv344fbi2s5pddkjkjzh600wkzc-code-1.122.1-bwrap` and it uses /nix/store instead of ~/.bin then yes, this might happen. But even in that case it is added to the very end of $PATH, so it will only use that path if it is missing in your ~/.bin. So really the only unwanted consequence of this might be that you run `x1ir0lv344fbi2s5pddkjkjzh600wkzc-code-1.122.1-bwrap` and expect it to **not exist** but it actually finds it in the /nix/store. But because the filename is prefixed by hash the probability of such thing is minimal.

The real reason why do we need to do this is because when agy is constructing nsjail it looks at $PATH and sees there /nix/store and it realizes that everything in $PATH is needed for the environment to function. So it forces agy to mount /nix/store inside of nsjail, making the whole store available to the nsjail. Since your original $PATH is already propagated and agy also mounted all directories from $PATH this makes everything in $PATH work by default.

> Also, how can I reproduce the bug to help validate the bug is fixed?

Just enable the sandbox and make sure to disable YOLO. Then ask agy to run `hostname` command for example. It will silently fail and will fallback to trying to run it on host, which will prompt you to give a permission. If you ask agy why it fall back to running on host it should give you an error it encountered.
