From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Fri, 30 Oct 2020 10:05:59 +0000
Message-ID: <101979.c719461509@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-719461509
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Jonathan,
Thank you for taking a look at this issue.

I agree that adding `hardeningDisable = [ "all" ];` to `mkDerivation` works perfectly fine.
However, I do not agree that this issue should be closed.

You might have missed the next paragraph of the documentation you quoted:
> Both parameters take a list of flags as strings. The special "all" flag can be passed to hardeningDisable to turn off all hardening. These flags can also be used as environment variables for testing or development purposes. 

Note the last sentence:
>These flags can also be used as environment variables for testing or development purposes.

This suggest to me that by just adding `hardeningDisable = all` to your environment variables should also work. This way you can quickly debug a package without needing to modify a `default.nix`. And I can confirm that this indeed used to work before.

If it should not be possible to change the hardening flags by chaining the environment variables I suggest that we change the wording of that sentence in the documentation. However I still think that this was an unintentional bug that should be resolved.
