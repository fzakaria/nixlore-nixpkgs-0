From: "MrTipson" <MrTipson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] label-studio: init at 1.22.0
Date: Wed, 18 Feb 2026 09:47:58 +0000
Message-ID: <491371.c3919769363@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371#issuecomment-3919769363
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all sorry for the mess, this is all a bit new to me. Second, there is a hash mismatch in the label-studio file for the override of `django-debug-toolbar`. The version for that is supposed to be `5.0.0` and i can't rebase atm.

A big part of how messy this is is the fact that I found that one test was failing due to `rfc3339` not being up to date, and while i did build all packages that directly depend on it, i only realised that its a much bigger change when the bot commented.

I stopped myself there because i realised i was flailing around, but i think its best I undo the `pyrfc3339` change and base it back on master, fixing the hash mismatch in the meantime.
