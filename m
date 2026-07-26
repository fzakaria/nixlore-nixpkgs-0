From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix segfaults and test timeout on darwin
Date: Sun, 26 Jul 2026 18:31:54 +0000
Message-ID: <545925.c5084829055@nixpkgs.nixlore.dev>
In-Reply-To: <545925@nixpkgs.nixlore.dev>
References: <545925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545925#issuecomment-5084829055
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. That is what I tested. All dependencies using ntl with threads and NTL_TLS_HACK=off still fails to link on darwin. 

I am now isolating a minimal patch to sage that makes ntl passed explicitly to the linker, this seems the most promising avenue. I'll report if I can pass tests and use sage this way, and post a PR if so.
