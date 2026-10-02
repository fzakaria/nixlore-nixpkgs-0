From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Fri, 02 Oct 2026 12:36:13 +0000
Message-ID: <569006.c5952464123@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-5952464123
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot about Hydra not building insecure packages 😅. At the moment, Firefox 140.17.0 is not knowingly insecure, so I removed the `insecure = true` flag for now, and merging it now will fix zotero with a source-built Firefox which is built on Hydra.

Once Firefox 140 has to be considered insecure, I'd switch to a binary release of Firefox 140, which is easy to "build" locally. This avoids prematurely switching to the in-development Zotero 11, and a lengthy (non-Hydra) Firefox build from source.
