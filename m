From: "C0Florent" <C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-manual-7.3
Date: Sun, 25 Oct 2026 14:46:17 +0000
Message-ID: <577968.c6399066329@nixpkgs.nixlore.dev>
In-Reply-To: <577968@nixpkgs.nixlore.dev>
References: <577968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577968#issuecomment-6399066329
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried in my config, and can confirm that
```nix
linux-manual.overrideAttrs {
  env.srctree = ".";
}
```
does work, but however
```nix
linux-manual.overrideAttrs (finalAttrs: {
  env.srctree = finalAttrs.src;
})
```
doesn't, so `"."` must be referring to something else here

However it fails differently compared with the version without `overrideAttrs`:
```
$ nix log /nix/store/7886g5g8zv61nlja378jzrkkbwkxvdx2-linux-manual-7.3.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/c6pm40ggi8yfbs2rgd371m3fnqzbia35-linux-7.3.tar.xz
source root is linux-7.3
setting SOURCE_DATE_EPOCH to timestamp 1792365298 of file "linux-7.3/virt/lib/irqbypass.c"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in tools/docs scripts/kernel-doc.py
find: 'scripts/kernel-doc.py': No such file or directory
tools/docs/test_doc_build.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/get_feat.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/gen-renames.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/check-variable-fonts.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/sphinx-pre-install: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/parse-headers.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/sphinx-build-wrapper: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/get_abi.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/gen-redirects.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/checktransupdate.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/find-unused-docs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
tools/docs/kdoc_diff: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
tools/docs/kernel-doc: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/z303fp2392r6rk0szj0qrly9klkf2hz3-linux-manual-7.3
checking for references to /build/ in /nix/store/z303fp2392r6rk0szj0qrly9klkf2hz3-linux-manual-7.3...
gzipping man pages under /nix/store/z303fp2392r6rk0szj0qrly9klkf2hz3-linux-manual-7.3/share/man/
^_<8B>^H^@^@^@^@^@^@^C^C^@^@^@^@^@^@^@^@^@patching script interpreter paths in /nix/store/z303fp2392r6rk0szj0qrly9klkf2hz3-linux-manual-7.3
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
No manual entry for kmalloc in section 9
```
So the package "builds" successfully but the `installCheckPhase` (which is `man -M "$out/share/man" -P cat 9 kmalloc >/dev/null`) fails, so I would assume it just doesn't build any man page at all
