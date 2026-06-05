From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `concatMapAttrs` is a bad and slow function
Date: Fri, 05 Jun 2026 18:46:37 +0000
Message-ID: <528515.c4634493745@nixpkgs.nixlore.dev>
In-Reply-To: <528515@nixpkgs.nixlore.dev>
References: <528515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528515#issuecomment-4634493745
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, this does have a behavior difference - with the old version, the nature of merging means the last attribute with a given name takes precedence. But with `listToAttrs`, the first attribute takes precedence. We could run a `reverseList` before running `concatMap` if we wanted to match behavior - or just document this.
