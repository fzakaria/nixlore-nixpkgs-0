From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: use -static-pie rather than -static
Date: Mon, 16 Mar 2026 14:41:54 +0000
Message-ID: <500172.c4068177669@nixpkgs.nixlore.dev>
In-Reply-To: <500172@nixpkgs.nixlore.dev>
References: <500172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500172#issuecomment-4068177669
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thanks. I didn't know there was a rewriting step before the spec rules.

So the spec rules get both `-static` and `-static-pie`, and the former wins because it is ordered first in the default spec. Then `ld` fails because it gets passed `-pie` but also non-relocatable objects.
