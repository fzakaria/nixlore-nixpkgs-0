From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnd: 0.38 -> 0.45
Date: Sat, 23 Aug 2025 18:53:17 +0000
Message-ID: <432745.c3217256554@nixpkgs.nixlore.dev>
In-Reply-To: <432745@nixpkgs.nixlore.dev>
References: <432745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432745#issuecomment-3217256554
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432745`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17178965476

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nnd

---

Error logs: `x86_64-linux`

nnd
<pre>    |
844 |                 4 => unsafe {mem::transmute::<f32, u32>(x as f32) as usize},
    |                              --------------------------^^^^^^^^^^
    |                              |
    |                              help: replace this with: `f32::to_bits`

warning: unnecessary transmute
   --> src/interp.rs:845:30
    |
845 |                 8 => unsafe {mem::transmute::<f64, usize>(x)},
    |                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
help: replace this with
    |
845 -                 8 => unsafe {mem::transmute::<f64, usize>(x)},
845 +                 8 => unsafe {f64::to_bits(x) as usize},
    |

warning: `nnd` (bin "nnd") generated 17 warnings
error: could not compile `nnd` (bin "nnd") due to 27 previous errors; 17 warnings emitted</pre>
