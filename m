From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: run smaller jobs on ubuntu-slim
Date: Mon, 24 Nov 2025 17:52:40 +0000
Message-ID: <464633.c3572031012@nixpkgs.nixlore.dev>
In-Reply-To: <464633@nixpkgs.nixlore.dev>
References: <464633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464633#issuecomment-3572031012
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other jobs fail because.. I can't tell, yet.

The `git` version in the `ubuntu-slim` image seems to be too old, it must be before [2.46](https://github.com/git/git/blob/debbc87557487aa9a8ed8a35367d17f8b4081c76/Documentation/RelNotes/2.46.0.adoc), which added `git config unset` (previously it was `git config --unset`).

2.46 was released in July 2024...

Unfortunately, there doesn't seem to be a list of things in the `ubuntu-slim` image, yet.

(the other relevant thing would be whether node 24 is already in there, which some of the JavaScript jobs make use of)
