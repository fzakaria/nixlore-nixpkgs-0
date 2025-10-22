From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: request reviews from maintainers of NixOS modules when changed
Date: Wed, 22 Oct 2025 13:55:05 +0000
Message-ID: <454385.c3432492924@nixpkgs.nixlore.dev>
In-Reply-To: <454385@nixpkgs.nixlore.dev>
References: <454385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454385#issuecomment-3432492924
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to implement this, and the easiest I can think of, is to create a map of maintainers to filenames based on the trusted checkout, then feed that into the maintainers check also.

It would trigger on _any_ change to the file, rather than if the eval changed, which is more like the OWNERS check than the package level check, since NixOS modules aren't "built" in any meaningful sense.
