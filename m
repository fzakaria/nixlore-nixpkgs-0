From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spit: init at 0.1
Date: Wed, 10 Sep 2025 18:17:14 +0000
Message-ID: <438953.c3276034605@nixpkgs.nixlore.dev>
In-Reply-To: <438953@nixpkgs.nixlore.dev>
References: <438953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438953#issuecomment-3276034605
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it should be `platforms = lib.platforms.linux;`...

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438953`
Commit: [`f33a320680dc824c78c2e222e398b7ff3175b5af`](https://github.com/NixOS/nixpkgs/commit/f33a320680dc824c78c2e222e398b7ff3175b5af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f33a320680dc824c78c2e222e398b7ff3175b5af..pull/438953/head))
Merge: [`f196139a8d8c2da52e2f4a356864018fd00d2ecb`](https://github.com/NixOS/nixpkgs/commit/f196139a8d8c2da52e2f4a356864018fd00d2ecb)

Logs: https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/17622714935

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spit

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- spit

---

Error logs: `x86_64-darwin`

spit
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash
clang -g -O2 -Wall -Wno-unused-parameter -Wextra -Wwrite-strings    spit.c   -o spit
spit.c:93:41: error: use of undeclared identifier &#x27;AT_EMPTY_PATH&#x27;
   93 |         int r = linkat(fd, &quot;&quot;, AT_FDCWD, dest, AT_EMPTY_PATH);
      |                                                ^
spit.c:108:2: error: call to undeclared function &#x27;getentropy&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  108 |         getentropy(&amp;r, sizeof r);
      |         ^
spit.c:305:6: error: call to undeclared function &#x27;fdatasync&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  305 |         if (fdatasync(fd) &lt; 0) {
      |             ^
3 errors generated.
make: *** [&lt;builtin&gt;: spit] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- spit

---

Error logs: `aarch64-darwin`

spit
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash
clang -g -O2 -Wall -Wno-unused-parameter -Wextra -Wwrite-strings    spit.c   -o spit
spit.c:93:41: error: use of undeclared identifier &#x27;AT_EMPTY_PATH&#x27;
   93 |         int r = linkat(fd, &quot;&quot;, AT_FDCWD, dest, AT_EMPTY_PATH);
      |                                                ^
spit.c:108:2: error: call to undeclared function &#x27;getentropy&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  108 |         getentropy(&amp;r, sizeof r);
      |         ^
spit.c:305:6: error: call to undeclared function &#x27;fdatasync&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  305 |         if (fdatasync(fd) &lt; 0) {
      |             ^
3 errors generated.
make: *** [&lt;builtin&gt;: spit] Error 1</pre>
