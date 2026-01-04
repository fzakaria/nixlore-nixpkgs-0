From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: fix cross-compilation from darwin
Date: Sun, 04 Jan 2026 05:55:31 +0000
Message-ID: <461685.r3624837013@nixpkgs.nixlore.dev>
In-Reply-To: <461685@nixpkgs.nixlore.dev>
References: <461685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461685#pullrequestreview-3624837013
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed libcap _does_ build go binaries for both the build and host platform. in particular, [we deal with that](https://git.kernel.org/pub/scm/libs/libcap/libcap.git/patch/?id=d628b3bfe40338d4efff6b0ae50f250a0eb884c7) by unsetting `GO_ARCH`, `GO_OS` when targeting the build-machine. that would imply the `GO_ARCH` we care to set is indeed the host one.

i have no darwin machine to test with but i spot-checked the native x86_64 -> x86_64 and x86_64 -> aarch64 builds and they look good.

fix the `disallowedReferences` bit & should be good to merge i think.
