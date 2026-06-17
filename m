From: "vanrein" <vanrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kip: init at 0.15.0
Date: Wed, 17 Jun 2026 05:57:20 +0000
Message-ID: <530983.c4726526428@nixpkgs.nixlore.dev>
In-Reply-To: <530983@nixpkgs.nixlore.dev>
References: <530983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530983#issuecomment-4726526428
X-GitHub-Login: vanrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: Got `kip up` working (presumably) by setting `KIP_REALM`, `kip down` seems to require more than just some envvars but there's no documentation on what.

There is [library documentation](http://kip.arpa2.net/) that includes a small introduction.  And I presume you found the man page [**kip(1)**](https://gitlab.com/arpa2/kip/-/blob/master/doc/man/kip.man) for the commandline that holds such a thing too.  Generally, `kip up` makes it easy to push out encrypted data, including identities of decrypters; the `kip down` then requires authentication to grant `kip down` by only the intended recipients.  Key material is handled inside `kipd`, content is not.

I don't know if you already have `kipd` running.  As for preparing its environment, did you spot the man page [**a2kip(8)**](https://gitlab.com/arpa2/kip/-/blob/master/doc/man/a2kip.man) in the repo?  It describes the management utility for a virtually hosted environment for `kipd` to run in. This details commandline parameters and two environment variables `KIP_VARDIR` and `KIP_KEYTAB` that are shared with `kipd` and applications that load the kip (daemon) libraries.

The purpose of `a2kip` is to create domain-specific structures, notably key material.  Places where this can be seen done are:

  * [test env for two domains](https://gitlab.com/arpa2/kip/-/blob/master/test/CMakeLists.txt#L187-215)
  * [kip-up and kip-down test](https://gitlab.com/arpa2/kip/-/blob/master/test/CMakeLists.txt#L336-351) as a set of processes running in a CMake-prepared and pypeline-run test context.
  * ["mkroot" container recipe for kip](https://gitlab.com/arpa2/mkroot/-/blob/master/internetwide/kip) holding the various files and startup scripts that are used to tweak a container into running the `kipd` as a service.  _I don't think this particular one would help you though._

FYI, the general multi-process test framework [pypeline](https://gitlab.com/arpa2/pypeline) as it is used in the tests above has its version-matched [PYPELINE.MD](https://gitlab.com/arpa2/kip/-/blob/master/PYPELINE.MD) in the project root.
