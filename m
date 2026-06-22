From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11{, -headless}: fix UB in markOop
Date: Mon, 22 Jun 2026 17:22:20 +0000
Message-ID: <532394.c4770991922@nixpkgs.nixlore.dev>
In-Reply-To: <532394@nixpkgs.nixlore.dev>
References: <532394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532394#issuecomment-4770991922
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding patch size, this would make the top 5 for large patches in `nixpkgs`:
```bash
> find . -type f -name '*.patch' -exec stat --printf='%s %n\n' -L {} \; > all-patches.txt
> sort -g -r all-patches.txt | head
784639 ./pkgs/by-name/mu/musicfree-desktop/bump-deps.patch
737943 ./pkgs/by-name/me/meshcentral/optionalDependencies.patch
506570 ./pkgs/by-name/so/solidtime-desktop/missing-hashes.patch
426230 ./pkgs/by-name/sa/satisfactorymodmanager/add-generated-files.patch
278233 ./pkgs/development/compilers/openjdk/11/patches/fix-oopdesc-ptr-alignment-ub.patch <-- from this PR
254785 ./pkgs/development/libraries/glibc/2.42-master.patch
254282 ./pkgs/applications/editors/vscode/extensions/ms-vscode.vscode-js-profile-table/package-lock-json.patch
206973 ./pkgs/development/python-modules/readabilipy/python3.13.6-compatibility.patch
200137 ./pkgs/development/tools/devpod/cargo-lock.patch
176112 ./pkgs/by-name/fo/foo2zjs/hbpl1.patch
```
Not ideal, not the worst. I created a version of the patch that is "only" around 2600 lines /  120k bytes (so about 50%, just outside the top 10), tested on x86 and aarch64. I removed the other architectures, as I cannot build/test them.
