From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] or-tools: enable SCIP support
Date: Tue, 07 Oct 2025 15:07:42 +0000
Message-ID: <435899.c3377347647@nixpkgs.nixlore.dev>
In-Reply-To: <435899@nixpkgs.nixlore.dev>
References: <435899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435899#issuecomment-3377347647
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was indeed a wrong argument that SCIP passed to ctest - see https://github.com/scipopt/scip/pull/169.
With this, the scip build succeeds.

I also took a closer look at the `openroad` build failure. If we build `or-tools` with scip support, we need to propagate it, else cmake code discovery fails (which is why `openroad` asked for `SCIP_ROOT`).
