From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qemu
Date: Wed, 29 Jul 2026 20:03:35 +0000
Message-ID: <547163.c5122877163@nixpkgs.nixlore.dev>
In-Reply-To: <547163@nixpkgs.nixlore.dev>
References: <547163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547163#issuecomment-5122877163
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the relevant test file `tls-tests.c` [runs when qemu is compiled with `gnuutils`](https://github.com/qemu/qemu/blob/e1705a25aff35635c360bbaba4c2731d019a422a/tests/qtest/meson.build#L378). `tls-tests.c` defines [the helpers](https://github.com/qemu/qemu/blob/e1705a25aff35635c360bbaba4c2731d019a422a/tests/qtest/migration/tls-tests.c#L138) that show in the error within a `#ifdef CONFIG_TASN1` check, but there's [a test](https://github.com/qemu/qemu/blob/e1705a25aff35635c360bbaba4c2731d019a422a/tests/qtest/migration/tls-tests.c#L503) that calls the helper outwith any `CONFIG_TASN1` check, meaning if `gnuutils` is included but `libtasn1` isn't then the build fails.

easiest fix would be to just include `libtasn1` in the minimal nixos package config, which i think is acceptable. this should probably also be fixed upstream but submitting changes to qemu is kind of a pain.

i'll open a pr to add the lib 👍
