From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Fri, 10 Apr 2026 15:38:36 +0000
Message-ID: <506152.c4224910539@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4224910539
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent the day trying to get `rules_python` to cooperate. I have come to the conclusion that while it supports local toolchains, these work completely different than the bundled "host toolchains" and those can't be disabled and also the local toolchains are never used unless explicitly configured to be used.

I'll probably not get to work on this much until Sunday, so if you have some time want to also take a stab at it that could be useful, because I could be missing something.
What I'll otherwise try next is check [before this](https://github.com/bazel-contrib/rules_python/blob/6295ea0443169c2434c6a1f0b0b0321aa34589d3/python/private/toolchains_repo.bzl#L366-L377) to patch the binary using `patchelf`. Though I'm not sure if that will work, because in my tests the Python binary wasn't even there to begin with (entirely missing where it was looking for it) - but that could be because of some other patches I had applied at the time, haven't checked yet without any patches to `rules_python`.
