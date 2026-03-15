From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: enable `strictflexarrays1` hardening flag by default
Date: Sun, 15 Mar 2026 06:22:50 +0000
Message-ID: <473648.c4062364903@nixpkgs.nixlore.dev>
In-Reply-To: <473648@nixpkgs.nixlore.dev>
References: <473648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473648#issuecomment-4062364903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have built a lot of packages [...] without stumbling across any new bugs caused by this.

The issue is runtime, though.  Violators will compile just fine but then fail when reaching a code path which breaks this condition (i.e. accesses beyond).  That might be annoying to discover.  An example reported just now [in chat](https://matrix.to/#/#staging:nixos.org) is `chromium`.
