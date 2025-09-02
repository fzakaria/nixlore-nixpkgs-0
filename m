From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: fix build with modern Clang on macOS
Date: Tue, 02 Sep 2025 16:54:46 +0000
Message-ID: <435110.c3246103308@nixpkgs.nixlore.dev>
In-Reply-To: <435110@nixpkgs.nixlore.dev>
References: <435110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435110#issuecomment-3246103308
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am afraid I don’t understand the ofborg failure there at all. `bazel_7` has already been building successfully on `aarch64-darwin`; this PR was just to get rid of the old LLVM ping. It seems like the build may fail in certain environments (though ofborg uses the sandbox) and perhaps it was not cached when ofborg ran its test?

This PR should at least not make the situation any worse, but I would recommend using `@ofborg build` to retry the builds on PRs with that problem. I suspect there may be demons lurking in the Bazel build.
