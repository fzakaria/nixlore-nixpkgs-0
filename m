From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add integration test for verifying that cryptsetup luksSuspend correctly wipes the volume key from memory
Date: Sat, 20 Jun 2026 21:03:34 +0000
Message-ID: <532499.c4759981371@nixpkgs.nixlore.dev>
In-Reply-To: <532499@nixpkgs.nixlore.dev>
References: <532499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532499#issuecomment-4759981371
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review, and your kind words -- and yes, you are definitely raising a good point :-)

I also thought about that, and plan to contribute a suitable test case to the cryptsetup project. Right now I believe that the test provided by this pull request is, independent of the future addition to cryptsetup's test suite, still a good idea, for the following reasons:

1. (weak) The cryptsetup people might say "it's a kernel issue" (and be mostly right about that), while the kernel people might say "it's a cryptsetup issue" (which is not fully wrong: if cryptsetup luksOpen would purge the keyring entry before exiting, then there would be no leak despite the kernel breaking its promise that the thread keyring is garbage collected after process exit) and while the systemd people might say "it's a joint cryptsetup+kernel issue" (which is mostly correct). So all three projects might reject a corresponding test.

2. (medium) Same reason you gave: We are in a unique position to actually carry it out.

3. (strong) This is not only testing cryptsetup or the kernel or systemd, but also the way how we are stringing all these components together. It is absolutely conceivable that (even with the kernel bug fixed) a Linux distribution reintroduces a leak, for instance by using the --link-vk-to-keyring feature of cryptsetup, deliberately adding the volume key to a persistent keyring. The test ensures that NixOS will not be such a Linux distribution. :-)

4. (right now moot, but might become strong in the nearish future) I plan on opening a pull request to merge https://codeberg.org/iblech/secure-suspend into nixpkgs, after I gather some more feedback on this project. This is a module delivering a new `security.secureSuspend.enable` setting with the stated goal that, if enabled, going to sleep will wipe the encryption keys and re-ask for them on resume. This stated goal should of course be tested. If the test in this pull request is merged, the later pull request could amend this test.

But let me also state that I'd be absolutely fine with this test not being merged. After all, I can run it myself just fine, and hopefully soonish cryptsetup will have a test for that; will warn if the kernel is buggy; and the kernel will be fixed. :-)
