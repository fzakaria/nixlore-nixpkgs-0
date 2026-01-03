From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add rust opt-in
Date: Sat, 03 Jan 2026 09:44:05 +0000
Message-ID: <476300.c3706931371@nixpkgs.nixlore.dev>
In-Reply-To: <476300@nixpkgs.nixlore.dev>
References: <476300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476300#issuecomment-3706931371
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, what bootstrapping issues are you envisioning here?

Git is required to build *a lot* of the Nixpkgs repository, particularly if you include fixed output derivations that use Git as a fetcher. If Rust – or any of Rust's dependencies – use Git, then we end up with Git having a circular dependency on itself.
