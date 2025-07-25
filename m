From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: unpin autotools
Date: Fri, 25 Jul 2025 19:56:22 +0000
Message-ID: <428315.c3120161806@nixpkgs.nixlore.dev>
In-Reply-To: <428315@nixpkgs.nixlore.dev>
References: <428315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428315#issuecomment-3120161806
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was indeed a hack, as `AC_CONFIG_AUX_DIR` points to `libltdl/config` which cannot be created during `autoreconfPhase` if `libltdl` doesn't exist. I've removed it and switched to calling `autogen.sh` in the repo.
