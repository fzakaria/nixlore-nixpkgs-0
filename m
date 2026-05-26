From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: non-deterministic builds
Date: Tue, 26 May 2026 11:09:51 +0000
Message-ID: <524215.c4543741432@nixpkgs.nixlore.dev>
In-Reply-To: <524215@nixpkgs.nixlore.dev>
References: <524215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524215#issuecomment-4543741432
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing three different behaviours, with no obvious pattern:

- Most frequently, a hash mismatch which – when built to correct the mismatch – points to a file like `.git/modules/src/libshared/objects/pack/tmp_rev_Gp8OD8` existing.
- Occasionally, a successful build with the expected hash.
- Occasionally, a build that fails during the `nix-prefetch-git` stage, with logs like this:

    ```
    removing `.git'...
    rm: cannot remove '/nix/store/2iiqmqq57plp16x3asfwg36qvkn4gqc1-taskserver-333bee7/.git/modules/src/libshared/objects/pack': Directory not empty
    ```

A `git bisect` on nixpkgs confirms afe6607f13e57dabfdf89a84d1e414855401c62b is the commit that started the failures, so it's definitely due to the v2.53.0 to v2.54.0 change.

Is `git` starting some background process that's continuing to write to the `.git` directories even after the blocking `git` processes have finished!?
