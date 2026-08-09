From: "Ivan-Johnson" <Ivan-Johnson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Sun, 09 Aug 2026 00:08:08 +0000
Message-ID: <534884.r4890137594@nixpkgs.nixlore.dev>
In-Reply-To: <534884@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#pullrequestreview-4890137594
X-GitHub-Login: Ivan-Johnson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Take this with a grain of salt though; I've never contributed to nixpkgs  🤷

Here's what I've done:
* Testing:
   * `github-copilot-cli` builds successfully as-is (version 1.0.73)
   * `update.sh` works: I'm able to run it, and then successfully build version 1.0.78
   * `copilot -p 'please say "Hello, World!"'` works as expected with both versions
* Code review:
  * I don't see any bugs (again: take this with a grain of salt)
  * I can confidently confirm the `github-copilot-${finalAttrs.version}.tgz`->`github-copilot-${finalAttrs.version}-${platform}.tgz` change is necessary and correct. ([See my duplicate implementation](https://github.com/Ivan-Johnson/nixpkgs/pull/1/changes/7883b98c6350f7b7bf4ce0a9ab65cac0996b1e37) for further details)
  * I'm also confident that the all of the new `autoPatchelfIgnoreMissingDeps` are necessary to fix build errors. I'm not qualified to judge if this is the best approach, but I can at least say that it fixes the build errors and that all the basic `copilot-cli` functionality seems to work.

Reviewed-by: Ivan-Johnson <Ivan-Johnson@users.noreply.github.com>
