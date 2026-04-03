From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: fixed for darwin
Date: Fri, 03 Apr 2026 23:24:45 +0000
Message-ID: <506214.c4185593889@nixpkgs.nixlore.dev>
In-Reply-To: <506214@nixpkgs.nixlore.dev>
References: <506214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506214#issuecomment-4185593889
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What build/runtime behavior were you observing on macOS prior to this PR? Was it a compile failure or did it build but crash immediately on launch?

I built and tested on x86_64-linux, build succeeds cleanly, patch applies without issues, and the wrapper correctly sets `FREI0R_PATH`, `LADSPA_PATH`, and `LD_LIBRARY_PATH` to valid store paths. Application functions as expected, Linux functionality is unaffected by these changes.

One thing worth a look: `FREI0R_PATH` and `LADSPA_PATH` are set unconditionally in `preFixup` for both platforms, but the mlt override explicitly disables JACKRACK because LADSPA doesn't exist on macOS. Those env vars pointing at non-functional paths on darwin probably won't cause crashes but it's inconsistent. Consider gating them with `lib.optionalString stdenv.hostPlatform.isLinux` the same way `LD_LIBRARY_PATH` is.
