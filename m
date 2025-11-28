From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Fri, 28 Nov 2025 14:38:49 +0000
Message-ID: <465497.rc2571873507@nixpkgs.nixlore.dev>
In-Reply-To: <465497.patch.89746696de5f@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev> <465497.patch.89746696de5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#discussion_r2571873507
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
> @@ -69,12 +69,14 @@
> [...]
> +    hash = "sha256-oTXRF7DXctGM70pzhGHN+/v/PgrST2Eyo+CyaabqGI0=";
>      deepClone = true;
>      fetchSubmodules = true;
>      # deepClone implies leaveDotGit, so delete the .git directories after
>      # fetching to distinguish from the submodule-leave-git-deep test.
>      postFetch = ''
> +      git -C "$out" log | tail | tee $out/git_log_tail.txt
> +      git -C "$out/nix-test-repo-submodule" log | tail | tee $out/nix-test-repo-submodule/git_log_tail.txt

I think it'd be useful to extend the comment above these lines to explain why these checks are here.
