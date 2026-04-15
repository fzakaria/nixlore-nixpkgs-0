From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: import attrsets with `.outPath` as paths
Date: Wed, 15 Apr 2026 08:08:52 +0000
Message-ID: <509749.c4250313685@nixpkgs.nixlore.dev>
In-Reply-To: <509749@nixpkgs.nixlore.dev>
References: <509749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509749#issuecomment-4250313685
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess I'm gonna have to stop being lazy about this and actually make a specific check/branch for handling it either way.

@CobaltCause As I said I don't have a strong opinion on whether or not `__toString` should count, and though I know that as I beginner I did think module imports worked _mostly_ the same as `builtins.import`, I also don't think most beginners would know or think about `__toString`, and it's a lot more likely they'll make a mistake like in roberth's message. Module imports differ from `builtins.import` in a myriad ways already (not least of which because they allow sets, functions, files containing sets, and files containing functions).

In my opinion, we could first implement _correct_ handling of sets containing `outPath`, since that has pretty clear uses already, making sure that `__toString` doesn't get into the import call, and then if we later find cases where `__toString` can reasonably be used, we can add support for it in a later PR (which would probably amount to removing a single check and adding a test).

@roberth what about only checking/supporting `outPath` and making sure that `__toString` is not used for the import?
