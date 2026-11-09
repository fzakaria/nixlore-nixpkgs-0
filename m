From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: vscode: fix ripgrep path for newer versions
Date: Mon, 09 Nov 2026 09:26:58 +0000
Message-ID: <585147.c6736630888@nixpkgs.nixlore.dev>
In-Reply-To: <585147@nixpkgs.nixlore.dev>
References: <585147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585147#issuecomment-6736630888
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we now have two reports of the same VS Code build failure: [#585142](https://github.com/NixOS/nixpkgs/issues/585142), which was closed as a duplicate of [#584492](https://github.com/NixOS/nixpkgs/issues/584492).

Both issues are caused by the changed location of the bundled ripgrep binary in newer VS Code versions.

This should be addressed by this PR, [#585147](https://github.com/NixOS/nixpkgs/pull/585147).

However, [#585279](https://github.com/NixOS/nixpkgs/pull/585279) has now been merged, reverting my previous backport in [#580502](https://github.com/NixOS/nixpkgs/pull/580502) because VS Code 1.144.0 failed to build.

Since this PR now contains the necessary ripgrep path fixes, I would like to reintroduce the VS Code update alongside those fixes, effectively restoring 1.144.0 with the build failure addressed.

My proposal is to undo the revert in this PR, test the combined changes again with `nixpkgs-review` and verify the build.

In parallel, I would also like to update VS Code on unstable to a newer version and, once that update has landed, backport the newer version to `release-26.05`.

This way, we can get the existing build failure fixed and restore the VS Code update without having to wait for the next upstream update.

Would you prefer this approach, or would you rather keep the ripgrep fix and the VS Code version update in separate PRs?
