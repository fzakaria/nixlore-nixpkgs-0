From: "nicolas-guichard" <nicolas-guichard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livegrep: init at 0-unstable-2026-01-06
Date: Wed, 15 Apr 2026 22:04:33 +0000
Message-ID: <510423.c4255920964@nixpkgs.nixlore.dev>
In-Reply-To: <510423@nixpkgs.nixlore.dev>
References: <510423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510423#issuecomment-4255920964
X-GitHub-Login: nicolas-guichard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I set `__structuredAttrs = true;` as suggested by nixpkgs-vet, then the Bazel build fails with:
```
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wrpqmchf2ccyc78gin6znncyw2nkzw67-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/jllqpwpxnvynjkj8mbnam7wcrr6bxs20-livegrep-Use-patched-rules_js-and-nodejs-from-nixpkgs.patch
patching file MODULE.bazel
patching file nixpkgs-toolchains/BUILD.bazel
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Extracting Bazel installation...
OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
Computing main repo mapping: 
ERROR: Error computing the main repository mapping: Invalid registry URL: -c: Registry URL has no scheme -- supported schemes are: http://, https:// and file://: -c
```

Note that `-c` comes from `bazelFlags` which is passed to the `bazel build` command line.
