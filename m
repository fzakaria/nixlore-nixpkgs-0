From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scuba: remove pkgsStatic evaluation, to finalAttrs
Date: Tue, 01 Dec 2026 00:25:14 +0000
Message-ID: <590082.c7296313598@nixpkgs.nixlore.dev>
In-Reply-To: <590082@nixpkgs.nixlore.dev>
References: <590082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590082#issuecomment-7296313598
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change must be reverted as it fundamentally breaks the package. SCUBA must run scubainit when it starts a co tainer to set up all of ther user's state and mimic the host system. It must also be built statically as per my comment because the container environment is unknown. Also, pkgsStatic should not affect nixpkgs evaluation time because it does not cause a new evaluation of nixpkgs. That is the whole point of the packageSets.

I apologize for not getting back to this sooner, I did not bring my computer with me on holiday and thought I left a comment before I left.
