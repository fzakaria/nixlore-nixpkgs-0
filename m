From: "Sm00shed" <Sm00shed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnum4: x86_64-darwin build failure with macOS 15.4+ SDK
Date: Thu, 09 Jul 2026 08:27:41 +0000
Message-ID: <536413.c4923128351@nixpkgs.nixlore.dev>
In-Reply-To: <536413@nixpkgs.nixlore.dev>
References: <536413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536413#issuecomment-4923128351
X-GitHub-Login: Sm00shed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Withdrawing the proposed fix (`ac_cv_func_strchrnul=no`). That is a per-package workaround, not a root cause fix.

Root cause: `darwinMinVersion = "14.0"` in `lib/systems/default.nix` is hardcoded and does not track the active SDK. With `apple-sdk_15`, the deployment target must be ≥15.4 — otherwise `strchrnul` and similar symbols trigger `-Werror=unguarded-availability-new` across the entire bootstrap chain (gnum4, tcl, bash, sqlite, ...).

Proper fix: derive `darwinMinVersion` from `darwinSdkVersion` in `lib/systems/default.nix`.
