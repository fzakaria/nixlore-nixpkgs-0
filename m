From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: move environment variables into env for structuredAttrs
Date: Sun, 15 Feb 2026 09:54:35 +0000
Message-ID: <489960.c3904062805@nixpkgs.nixlore.dev>
In-Reply-To: <489960@nixpkgs.nixlore.dev>
References: <489960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489960#issuecomment-3904062805
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't know what's going on here or if the cycle could/should be broken in some other place, but a fix that seems to work is to move the testing env variables back to `lib.optionalString finalAttrs.doInstallCheck` instead of `lib.optionalAttrs` on the whole attrset. Since it's not urgent I'd also like the `lix` maintainers to weigh in first.
