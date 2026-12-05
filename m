From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penguin-mail: init at 1.0.12
Date: Sat, 05 Dec 2026 20:40:29 +0000
Message-ID: <596282.c7445014182@nixpkgs.nixlore.dev>
In-Reply-To: <596282@nixpkgs.nixlore.dev>
References: <596282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596282#issuecomment-7445014182
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Both fixed in 9b0fd05b4eb3:

- Dropped `openssl` (nothing in the lock uses `openssl-sys`) and added `aws-lc` to `buildInputs` with `env.AWS_LC_SYS_USE_SYSTEM = true`. The binary now links the system `libcrypto` from `aws-lc`; local build + `--version` pass.
- The "Things done" section now follows the template.

I could not reproduce the aarch64-linux result locally (no cross builder here) — it should have the same root cause.
