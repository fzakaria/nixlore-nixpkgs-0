From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: option for open kernel modules is no longer nullable
Date: Wed, 03 Jun 2026 17:03:23 +0000
Message-ID: <521084.c4614854117@nixpkgs.nixlore.dev>
In-Reply-To: <521084@nixpkgs.nixlore.dev>
References: <521084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521084#issuecomment-4614854117
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off, I simply didn't consider the downstream stuff. I apologize for how thrown-together this PR is 😓 I underestimated its significance.

However, I still think this change, with some added downstream changes, is still justified. The current setup produces undesirable behavior. When leaving `open` unset, the assertion doesn't even get to run:
https://github.com/user-attachments/assets/5c91bf1a-ed58-4cbe-833c-57ad5e4d466e

This could probably be fixed while keeping the current setup. However, its design doesn't feel very good to me. Having the non-nullability of the option be enforced by an assertion rather than the option type means it isn't documented in the option search[^1], is semantically poor, and leads to problems like the above error.

The 555 drivers are 2 years old; at this point, there's little reason for people to be using them. Even if they are, the open modules technically support drivers as old as 515, which are 4 years old. The Turing architecture, the oldest hardware supported by the open modules, is 8 years old. Ultimately, there are very few cases where you strictly _can't_ have the open modules enabled. I understand that they were previously enabled by default and there's good reason to require that they be manually enabled/disabled[^2], but the behavior of providing a default value for version <560 feels pointless.

On the note of a default value: I only just realized that this PR goes against the previous decision to require that the option be explicitly set. I'd be willing to instead have no default value at all, but I think that if the type change is agreeable, it might be worth briefly re-considering it.

For right now, I'm going to remove the default value entirely and add a warning about old open module versions.

[^1]: This was actually what originally inspired me to make this PR. I encountered the screenshotted error, went to the option search to double-check the type, then inspected the source code a bit to ultimately figure out what was going on. No fun.
[^2]: Albeit I don't understand the reasons themselves too well. Regardless, I defer to y'all's judgement on that.
