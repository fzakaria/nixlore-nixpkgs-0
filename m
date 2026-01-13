From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: correct and simplify canExecute condition regarding march
Date: Tue, 13 Jan 2026 15:42:03 +0000
Message-ID: <479638.r3656491263@nixpkgs.nixlore.dev>
In-Reply-To: <479638@nixpkgs.nixlore.dev>
References: <479638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479638#pullrequestreview-3656491263
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Gotta think this through.

Some definitions:
- **F** = `final ? gcc.arch`
- **P** = `platform ? gcc.arch`
- **E** = `architectures.canExecute final.gcc.arch platform.gcc.arch`

| F | P | E | (F∧P)→E | P→¬F | **BEFORE** | P→(F∧E) | **AFTER** | Match? |
|:-:|:-:|:-:|:-------:|:----:|:----------:|:-------:|:---------:|:------:|
| 0 | 0 | * |    1    |   1  |   **1**    |    1    |   **1**   |   ✓    |
| 0 | 1 | * |    1    |   1  |   **1**    |    0    |   **0**   |   ✗    |
| 1 | 0 | * |    1    |   1  |   **1**    |    1    |   **1**   |   ✓    |
| 1 | 1 | 0 |    0    |   0  |   **0**    |    0    |   **0**   |   ✓    |
| 1 | 1 | 1 |    1    |   0  |   **1**    |    1    |   **1**   |   ✓    |

Row 2 (F=0, P=1) is the bug: the old comment said *"if platform has gcc.arch defined but final doesn't, don't assume it can be executed"* but `(P → ¬F)` evaluates to `true` in that case, making the whole expression `true`.

Here's the same table, with semantic interpretations.

| Scenario | Meaning | BEFORE | AFTER | Correct |
|----------|---------|:------:|:-----:|:-------:|
| Neither has gcc.arch | Basic CPU compatibility check | ✓ | ✓ | ✓ |
| Platform has gcc.arch, final doesn't | Platform needs x86-64-v3, final unspecified | ✓ | ✗ | **AFTER** |
| Final has gcc.arch, platform doesn't | Final is more capable, platform is basic | ✓ | ✓ | ✓ |
| Both have gcc.arch, incompatible | e.g., final=x86-64, platform=x86-64-v3 | ✗ | ✗ | ✓ |
| Both have gcc.arch, compatible | e.g., final=x86-64-v3, platform=x86-64-v3 | ✓ | ✓ | ✓ |

I think the fix correctly expresses *"If the target platform requires a specific CPU microarchitecture, the executing platform must also declare one and be capable of running that code."*

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
