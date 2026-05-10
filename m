From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Sun, 10 May 2026 19:20:23 +0000
Message-ID: <514498.c4416122073@nixpkgs.nixlore.dev>
In-Reply-To: <514498@nixpkgs.nixlore.dev>
References: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498#issuecomment-4416122073
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Readers might be interested in my proposed workaround.

Hi @g-branden-robinson. One of the first things I tried when I found this issue and confirmed that it comes from `groff` is trying to render with `-rcR=0` like suggested in https://savannah.gnu.org/bugs/?68326, however the issue is that this changes the semantics of the rendered document. If I remember correctly I couldn't fully search text inside the document anymore with `less` (because now it is not rendered as a single page anymore), rendering the manpage useless.
