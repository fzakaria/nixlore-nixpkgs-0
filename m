From: "pnavais" <pnavais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recode: 3.7.16 -> 3.7.17
Date: Wed, 07 Oct 2026 18:41:40 +0000
Message-ID: <571390.c6044459694@nixpkgs.nixlore.dev>
In-Reply-To: <571390@nixpkgs.nixlore.dev>
References: <571390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571390#issuecomment-6044459694
X-GitHub-Login: pnavais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jcumming

This bump to 3.7.17 includes the upstream fix for macOS libiconv listing the same alias under more than one charset group (e.g. `WINDOWS-874`), which was aborting `recode`'s check phase on Darwin and breaking dependents like `fortune` (see [rrthomas/recode#81](https://github.com/rrthomas/recode/pull/81)).

Would you be able to take a look and merge when convenient? That would unblock successful Darwin builds without needing local overlays. Much appreciated.
